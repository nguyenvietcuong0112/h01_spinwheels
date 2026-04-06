import Foundation
import google_mobile_ads

class NativeAdFactory : FLTNativeAdFactory {
    func createNativeAd(_ nativeAd: GADNativeAd, customOptions: [AnyHashable : Any]?) -> GADNativeAdView? {
        let nib = UINib(nibName: "NativeAdView", bundle: nil)
        let adView = nib.instantiate(withOwner: nil, options: nil).first as! GADNativeAdView
        
        adView.headlineView = adView.findViewById("ad_headline")
        adView.bodyView = adView.findViewById("ad_body")
        adView.callToActionView = adView.findViewById("ad_call_to_action")
        adView.iconView = adView.findViewById("ad_app_icon")
        adView.priceView = adView.findViewById("ad_price")
        adView.starRatingView = adView.findViewById("ad_stars")
        adView.storeView = adView.findViewById("ad_store")
        adView.advertiserView = adView.findViewById("ad_advertiser")
        adView.mediaView = adView.findViewById("ad_media") as? GADMediaView
        
        (adView.headlineView as? UILabel)?.text = nativeAd.headline
        adView.mediaView?.mediaContent = nativeAd.mediaContent
        
        (adView.bodyView as? UILabel)?.text = nativeAd.body
        adView.bodyView?.isHidden = nativeAd.body == nil
        
        (adView.callToActionView as? UIButton)?.setTitle(nativeAd.callToAction, for: .normal)
        adView.callToActionView?.isHidden = nativeAd.callToAction == nil
        
        (adView.iconView as? UIImageView)?.image = nativeAd.icon?.image
        adView.iconView?.isHidden = nativeAd.icon == nil
        
        (adView.starRatingView as? UIImageView)?.image = imageForStars(nativeAd.starRating)
        adView.starRatingView?.isHidden = nativeAd.starRating == nil
        
        (adView.advertiserView as? UILabel)?.text = nativeAd.advertiser
        adView.advertiserView?.isHidden = nativeAd.advertiser == nil
        
        adView.nativeAd = nativeAd
        
        return adView
    }
    
    // Helper to find views by tag since iOS doesn't have R.id like Android
    // We will use tags in the XIB file to identify views.
    // 1: app_icon, 2: headline, 3: advertiser, 4: stars, 5: body, 6: price, 7: store, 8: call_to_action, 9: media
    
    private func imageForStars(_ rating: NSDecimalNumber?) -> UIImage? {
        return nil // Placeholder
    }
}

extension UIView {
    func findViewById(_ name: String) -> UIView? {
        let tag: Int
        switch name {
        case "ad_app_icon": tag = 1
        case "ad_headline": tag = 2
        case "ad_advertiser": tag = 3
        case "ad_stars": tag = 4
        case "ad_body": tag = 5
        case "ad_price": tag = 6
        case "ad_store": tag = 7
        case "ad_call_to_action": tag = 8
        case "ad_media": tag = 9
        default: return nil
        }
        return self.viewWithTag(tag)
    }
}
