Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP5WU-0000Yq-Sy
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 09:25:14 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59013)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.trudel-lapierre@canonical.com>)
	id 1hP5WT-0000Wy-7M
	for grub-devel@gnu.org; Fri, 10 May 2019 09:25:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mathieu.trudel-lapierre@canonical.com>)
	id 1hP5WP-0005hV-SS
	for grub-devel@gnu.org; Fri, 10 May 2019 09:25:10 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:52823)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mathieu.trudel-lapierre@canonical.com>)
	id 1hP5WP-0005eA-3J
	for grub-devel@gnu.org; Fri, 10 May 2019 09:25:09 -0400
Received: from mail-it1-f200.google.com ([209.85.166.200])
	by youngberry.canonical.com with esmtps
	(TLS1.0:RSA_AES_128_CBC_SHA1:16) (Exim 4.76)
	(envelope-from <mathieu.trudel-lapierre@canonical.com>)
	id 1hP5WL-0006NJ-0X
	for grub-devel@gnu.org; Fri, 10 May 2019 13:25:05 +0000
Received: by mail-it1-f200.google.com with SMTP id w1so5170929itk.4
	for <grub-devel@gnu.org>; Fri, 10 May 2019 06:25:04 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=gg8eXprHHxJ71q+XXMw3RN86vzQdeOI0kWKBwewfK20=;
	b=QlSePrNU3F2dKbvMYReCzXJmQLPPn+U+KWjleMvF5T9PACr9/Ut+sUj/fxuMiL5pNI
	TWXJ2ermwTqwHpJqaW84fO8vZsWUk36SdR0A4XHPwsDmwhYEV4QDEpPGlPjGvGuidzIt
	0jF4y3axC4TrVpdI2hXyrJi4+7JCURn19xDjkTMOF+1pwyGOrCiOEEKYXS2bkLQFd3NK
	swugoS4cFxLPnA8GucVhscHjc/fbm2/agjRsjicyBtlzjT8+1ur4jNKdshpwCThyCKkg
	l3vKr6vNdYXi2WIIWhONjxfDRMI3CVDd6ySKKwKoKIFyeKrdeN1weWG+fWatY5lhZ2nu
	JHww==
X-Gm-Message-State: APjAAAUZRl9NYj43jEjOfkY5GsOm+xdnlr74iJyUEk2wTZZ9DE89pmBa
	f6vLcnBjJJvMQAxoKnqk31dTEDtpsgqv44I4kuPx5wVvoEvGW/q+B9MTRqnCega3BNqie2RGZDA
	LBhZxizqnSF0xFmO+u1B3bF56pIAMFuqFXMzvPRIEVgt/
X-Received: by 2002:a6b:6f17:: with SMTP id k23mr7108492ioc.305.1557494704108; 
	Fri, 10 May 2019 06:25:04 -0700 (PDT)
X-Google-Smtp-Source: APXvYqxLupsgAqFnP78Xp/WBPXMrejRLyLmiA+CSQjqsOP4zep38Coeq5ivLm45DsUFqkNiuzeXy2bPB2/Nx4GzTQ0w=
X-Received: by 2002:a6b:6f17:: with SMTP id k23mr7108479ioc.305.1557494703895; 
	Fri, 10 May 2019 06:25:03 -0700 (PDT)
MIME-Version: 1.0
References: <20190429175702.4010-1-mathieu.trudel-lapierre@canonical.com>
	<20190510113849.uqz2x6uhjsvkbn3l@tomti.i.net-space.pl>
	<0611a659-ed7c-a176-26fd-fd08067ce1af@slint.fr>
In-Reply-To: <0611a659-ed7c-a176-26fd-fd08067ce1af@slint.fr>
From: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
Date: Fri, 10 May 2019 09:24:53 -0400
Message-ID: <CAF_rnBTrZMnMRGCpmtdqm1+N-VuSsXbsyKqfwUjOYk64pziY2g@mail.gmail.com>
Subject: Re: [PATCH] video: skip 'text' gfxpayload if not supported, to
	fallback to default
To: Didier Spaier <didier@slint.fr>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>, 
	Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Fri, 10 May 2019 13:25:14 -0000

On Fri, May 10, 2019 at 7:52 AM Didier Spaier <didier@slint.fr> wrote:
>
> On 10/05/2019 13:38, Daniel Kiper wrote:
> > On Mon, Apr 29, 2019 at 01:57:02PM -0400, Mathieu Trudel-Lapierre wrote:
> >> On UEFI, 'text' gfxpayload is not supported, but we still reach parse_modespec
> >> with it, which will obviously fail. Fortunately, whatever gfxpayload is set,
> >> we still still have the 'auto' default to fall back to. Allow getting to this
> >> fallback by not trying to parse 'text' as a modespec.
> >>
> >> This is because 'text' correctly doesn't parse as a modespec, and ought to have
> >> been ignored before we got to that point, just like it is immediately picked if
> >> we're running on a system where 'text' is a supported video mode.
>
> As an aside, in a grub.cfg intended for both legacy and UEFI booting, can I
> condition setting either 'vga=normal' or 'gfxpayload=text' depending on the
> context detected by grub? If yes, how?
>

In grub.cfg; you can check if you're on the right platform by checking

$grub_platform

On UEFI, it will read "efi".


-- 

Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
Freenode: cyphermox, Jabber: mathieu.tl@gmail.com
4096R/65B58DA1 818A D123 0992 275B 23C2  CF89 C67B B4D6 65B5 8DA1

