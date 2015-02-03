Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIcZi-0006mb-HR
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 07:27:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36440)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIcZf-0006kr-VY
	for grub-devel@gnu.org; Tue, 03 Feb 2015 07:27:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIcZb-0000XJ-1P
	for grub-devel@gnu.org; Tue, 03 Feb 2015 07:27:23 -0500
Received: from mail-wg0-f43.google.com ([74.125.82.43]:48146)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIcZa-0000Vn-Sq
	for grub-devel@gnu.org; Tue, 03 Feb 2015 07:27:18 -0500
Received: by mail-wg0-f43.google.com with SMTP id y19so44308266wgg.2
	for <grub-devel@gnu.org>; Tue, 03 Feb 2015 04:27:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=LOAElbyM369XpI98UVpqrbbm9jvUYmc8OKxmrzaqLTE=;
	b=lm0rIrg7D2LQuQDWgQZmoesY+quH7WEFNBD/ZH/0qBuLSz9IZfhWNt+RG3Yi4HogKT
	2alHCttFauTvWGlWINlgZX2kAyrsgmyZH9P4HCQQjTlUDgJl2d/DQT6orCf0gdC3Jh9l
	cEMvUntkXDgMnOm1X+S3Wka2EdVCFGwFqzUjSDZIGoLHzUTjZ96uxoDiy1TGfdAfU73X
	h9o9kQ8MkmB8UJY/baGWhk4xT1lOl5Aws3pKByF6vtQcmX0C6FqIpT/3/bJQnQpucnD+
	fsIh7kCAWLiXI4+2dCy0tftOXr8j19XDtOv6UF168gkGutN5v/w6LHte/PYZ1PhsfixP
	D7kQ==
X-Gm-Message-State: ALoCoQmWdBtmHbC3bDeJCPhGonklj9scNAM5kVTc5NZHSFneNoRV9lZpX7t3nhebICFnraUC8Wkr
X-Received: by 10.180.12.75 with SMTP id w11mr34853403wib.9.1422966438050;
	Tue, 03 Feb 2015 04:27:18 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id l6sm32433028wjx.33.2015.02.03.04.27.16
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 03 Feb 2015 04:27:17 -0800 (PST)
Date: Tue, 3 Feb 2015 12:27:14 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
Message-ID: <20150203122714.GU4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
	<20150201105112.GO4278@bivouac.eciton.net>
	<CAN9vWDLET8ef2hUL01yeQ__CvpQWxJ-xvxL9uy=qbd-1hsJO0A@mail.gmail.com>
	<20150201123253.GP4278@bivouac.eciton.net>
	<CAN9vWD+3N73iaD6n2rYaEp-mWrKJkbxk2WJXz7MC-NXXLd9OCg@mail.gmail.com>
	<CAN9vWDKgz5p9xqK3q9+f=Yz4JuSg-6L0uw9dMrutkFUTjyW+Ng@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAN9vWDKgz5p9xqK3q9+f=Yz4JuSg-6L0uw9dMrutkFUTjyW+Ng@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.43
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Feb 2015 12:27:24 -0000

Hi Michael,

Sorry for delay - travelling back from FOSDEM, then catching up on
work.

On Tue, Feb 03, 2015 at 08:26:58AM +0100, Michael Zimmermann wrote:
> I reverted his commits and compiled using O3 and it worked, but: I get
> the same error on runtime:
> 
> relocation 0x2f is not implemented yet
> Aborted. Press any key to exit.bdev_dec_ref:242: last ref,
> 
> So I guess the upstream GRUB is affected, too the error just happens
> at runtime.

I had a look at your tree. There's some interesting stuff in there,
like the U-Boot framebuffer and the touchscreen support. 

However, the way the repo is currently set up makes it very difficult
for me to look at it for debugging. If you would be willing to take
the time to clean it up for easier tracking against upstream, get in
touch offline and I can provide some pointers about how to do that.
(It would make your own life easier as well.)

/
    Leif

