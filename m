Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eCQjT-000535-8B
	for mharc-grub-devel@gnu.org; Wed, 08 Nov 2017 08:49:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <haojian.zhuang@linaro.org>) id 1eCJWL-00045o-NK
	for grub-devel@gnu.org; Wed, 08 Nov 2017 01:07:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <haojian.zhuang@linaro.org>) id 1eCJWG-0008An-Oe
	for grub-devel@gnu.org; Wed, 08 Nov 2017 01:07:29 -0500
Received: from mail-pl0-x229.google.com ([2607:f8b0:400e:c01::229]:56617)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <haojian.zhuang@linaro.org>)
	id 1eCJWG-0008Ae-Gk
	for grub-devel@gnu.org; Wed, 08 Nov 2017 01:07:24 -0500
Received: by mail-pl0-x229.google.com with SMTP id 63so648658pld.13
	for <grub-devel@gnu.org>; Tue, 07 Nov 2017 22:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=reply-to:subject:to:cc:references:from:message-id:date:user-agent
	:in-reply-to:content-language:content-transfer-encoding:mime-version;
	bh=EA9T6K/OCpMHJ6upfVp/FrG4uCu36ZpoezIYUK9ylVY=;
	b=F2erwI1T4XPyYF43At4co9N5vRqPNkNxPpFnOXlwKECEBJjfESiBujYteBbdtCWNrh
	PuVM0JwXaru5DF3G6nAdUPhwUYraEYR7jRpAfnBp37RR7ra2RI/7RV6qu2U8nHNR6aj+
	LGPc9sAGEn0WhJvsxvEDeAR3ZZHVcRaLSdNew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:reply-to:subject:to:cc:references:from
	:message-id:date:user-agent:in-reply-to:content-language
	:content-transfer-encoding:mime-version;
	bh=EA9T6K/OCpMHJ6upfVp/FrG4uCu36ZpoezIYUK9ylVY=;
	b=aeKLkoBMXqeVIs5JMhfGtEG5s57nzQUJDZE4FgDZ3bIBjhkfKURtwIU9nJqytru/LA
	BLrh6CvvLv494ELPbxJf0SGpn63zokVmkKLfBuqloHh8OlPW0UD1t0vGKazxnt4LWPJz
	DtytV9UB166Fa4pHW0H0PmEuLqFAb3wUr1r6kTOTaKxc1n6+x31hFZYOcWvPrjciPU17
	7f9F7aFc8Mg2s3STXnorlxjpGro4lYqrKC92gSp4eSUuy9jLk21DUUuv3/FXSgoySNjr
	VVhAbnXAYTtzcVB2vw/SFwl25jzOjIQFCczwYTfqKYm8QzQo20tWvca8CS5P2uJlkD44
	gnJQ==
X-Gm-Message-State: AJaThX6/2VkFR4wB0iVQ4ANRk4ufRL+3Yfb4g/XHltvuupP8cF37I4NS
	YmlzANXgWsK05zzQd5OH8jlIuw==
X-Google-Smtp-Source: ABhQp+R2FV8AzxuyZbyEZfead7V5Wus2PZQl7e3F6K8En8X0LsJVdCkgo4CEZzvOA/Ts9wFEhiGGLw==
X-Received: by 10.84.235.69 with SMTP id g5mr1231311plt.239.1510121243038;
	Tue, 07 Nov 2017 22:07:23 -0800 (PST)
Received: from BY2PR15MB0728.namprd15.prod.outlook.com ([132.245.246.61])
	by smtp.gmail.com with ESMTPSA id
	f11sm6173853pfd.82.2017.11.07.22.07.20
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Tue, 07 Nov 2017 22:07:21 -0800 (PST)
Received: from [192.168.9.22] (10.170.177.21) by
	BY2PR15MB0728.namprd15.prod.outlook.com (10.164.170.150) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P256) id
	15.20.197.13 via Mailbox Transport; Wed, 8 Nov 2017 05:46:20 +0000
Reply-To: haojian.zhuang@linaro.org
Subject: Re: GRUB issue on device priority
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: Fathi Boudra <fathi.boudra@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	"edk2-devel@lists.01.org" <edk2-devel@lists.01.org>, okuji@enbug.org,
	grub-devel@gnu.org
References: <5efb001e-f292-9f22-edae-a617147749c6@linaro.org>
	<CAEaD8JPD1qPot_GMzJ02-=8WyTiwfnEmhmHmEq+Y=wKDB95DDQ@mail.gmail.com>
From: Haojian Zhuang <haojian.zhuang@linaro.org>
Message-ID: <3239f02f-73ce-0bd3-681b-494d378d3ebd@linaro.org>
Date: Wed, 8 Nov 2017 13:46:13 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
In-Reply-To: <CAEaD8JPD1qPot_GMzJ02-=8WyTiwfnEmhmHmEq+Y=wKDB95DDQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-MS-Exchange-Organization-Network-Message-Id: 971f9bd8-7cf9-4402-b760-08d5266c0b10
X-MS-Exchange-Organization-AuthSource: BY2PR15MB0728.namprd15.prod.outlook.com
X-MS-Exchange-Organization-AuthAs: Anonymous
X-TMN: [lAo/fK438wlbCqYZbOLmJX87+wmDcesH]
X-MS-Exchange-Organization-MessageDirectionality: Originating
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::229
X-Mailman-Approved-At: Wed, 08 Nov 2017 08:49:30 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Nov 2017 06:07:30 -0000

On 2017/11/7 23:14, Vladimir 'phcoder' Serbinenko wrote:
> 
> 
> On Tue, Nov 7, 2017, 15:23 Haojian Zhuang <haojian.zhuang@linaro.org 
> <mailto:haojian.zhuang@linaro.org>> wrote:
> 
>     Hi all,
> 
>     It seems there's a device priority issue in GRUB.
> 
> Please use mailing list for grub, not just messaging random people some 
> of whom have left project 10 years ago.

Sure. Just find the mailing account. Loop grub-devel@gnu.org.

> 
> 
>     All block io handles are linked into the list in edk2, and GRUB could
>     fetch it. Then GRUB creates its own ascending on HD priority.
> 
> What do you mean by "priority"? It's just disk numbers that don't change 
> anything.

Yes, it's disk numbers and it causes an issue.

In edk2, I organize all handles in sequence. For example, eMMC is the 
first BlockIO device, and SD is the second BlockIO device.

In GRUB, it resorts the sequence by ascending order on UUID (device 
path). Since both eMMC and SD controllers are varient of one IP, use the 
same device driver for these two devices. Then UUIDs are in below. GRUB 
names SD with HD0 and eMMC with HD1. The disk numbers are inverted by GRUB.

> 
>     add_device():
>         for (p = devices; *p; p = &((*p)->next)) {
>           ret = grub_efi_compare_device_paths
>     (grub_efi_find_last_device_path
>     ((*p->device_path),
>                               
>     grub_efi_find_last_device_path->device_path));
>           if (ret == 0) {
>             ret = grub_efi_compare_device_paths ((*p)->device_path,
>                                                  d->device_path);
>           }
>           if (ret == 0) {
>             return;
>           } else if (ret > 0) {
>             break;
>           }
>         }
>         ...
> 
>     In the HiKey platform, I prepared the same driver for both eMMC and SD.
>     So the device paths are in below.
>     SD: /HardwareVendor(0d51905b-b77e-452a-a2c0-eca0
>     cc8d514a)[9: 00 e0 23 f7 00 00 00 00 00 ]/UnknownMessaging(1a)/EndEntire
>     eMMC: /HardwareVendor(0d51905b-b77e-452a-a2c0-eca0
>     cc8d514a)[9: 00 d0 23 f7 00 00 00 00 00
>     ]/UnknownMessaging(1d)/Ctrl(0)/EndEntire
> 
>     #define MSG_SD_DP                   0x1A
>     #define MSG_EMMC_DP                 0x1D
> 
>     In the second level, the device paths are different.
> 
>     And GRUB resort the sequence by ascending order (with above code). So SD
>     device always gets higher priority than eMMC device.
> 
>     If we always use installer to install OS, it may not an issue. Since
>     installer could create grub.cfg by itself. But it imports another issue
>     on lacking of persistent variable storage. And we need to deploy system
>     without installer on embedded device.
> 
>     How to fix the priority issue? Fix in GRUB or something else?
> 
> You shouldn't rely on any particular GRUB device ordering. The easiest 
> way is to use UUID.

I failed to find root by uuid. I don't know why. But I found that I can 
make use of "-hint" with multiple parameters. Then this issue could be 
fixed.

Great thanks for your help.

Best Regards
Haojian

