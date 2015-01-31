Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHWUK-0006LT-Ji
	for mharc-grub-devel@gnu.org; Sat, 31 Jan 2015 06:45:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38817)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHWUI-0006L7-EP
	for grub-devel@gnu.org; Sat, 31 Jan 2015 06:45:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHWUE-0000WU-FQ
	for grub-devel@gnu.org; Sat, 31 Jan 2015 06:45:18 -0500
Received: from mail-we0-f174.google.com ([74.125.82.174]:54002)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHWUE-0000WD-9X
	for grub-devel@gnu.org; Sat, 31 Jan 2015 06:45:14 -0500
Received: by mail-we0-f174.google.com with SMTP id w55so25971175wes.5
	for <grub-devel@gnu.org>; Sat, 31 Jan 2015 03:45:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=XsYZT9qpcnS6KR3CXW7LDH1v1NhfUCgD5u22C4NPhyo=;
	b=gvxBRdhs8NtfE9y/mLQj7dOlZ/NU1EaXLxqCiuYLrc0nzv12c+FlDeXs7v5jZUhE1R
	HWA86KX10zAYnX7Re4dhfSCnIFOrhwXYx/0TwdITvMf3pJzkXyrJsqd3Mgyb+76iQTsq
	NW0RsNbgN0aFJxkksaOC/uIkJefjmvC1uJl273xH9z6dzripC8JEcyLBAfU65JgT4pKZ
	qiIZp5jq7uuso09di/FUMxt+xNjZRObNJ9ywN/tfGnjPXskxb37yHsYFKuXP1/lq1O5K
	SQr8SKfdbnHkgQah2k/a8Z9Cj+jUiwFJa2y2It0/qNRjCuVZ917LlolOOmC+KRTzvZEo
	3h8Q==
X-Gm-Message-State: ALoCoQnVrmNrhmFBVJnLaMlTp3QmHU4uD47KTQHOI6ygSmx7HsCAx0/w3mtKLcSU2mJ5Kreg3P5i
X-Received: by 10.180.19.7 with SMTP id a7mr3915866wie.62.1422704713140;
	Sat, 31 Jan 2015 03:45:13 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id ud9sm10939983wib.5.2015.01.31.03.45.11
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sat, 31 Jan 2015 03:45:12 -0800 (PST)
Date: Sat, 31 Jan 2015 11:45:09 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
Message-ID: <20150131114509.GN4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.174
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
X-List-Received-Date: Sat, 31 Jan 2015 11:45:19 -0000

On Sat, Jan 31, 2015 at 12:35:34PM +0100, Michael Zimmermann wrote:
> when compiling grub with O2 or O3 on a ARM target mkimage fails with
> "error: relocation4 X is not implemented yet" for
> R_ARM_THM_MOVT_ABS and R_ARM_THM_MOVW_ABS_NC (thumb)
> or R_ARM_MOVW_ABS and R_ARM_MOVW_ABS_NC (arm)

To help me try to reproduce:
What are your complete config options (how are you adding the -O2/O3)?
What toolchain version (output of gcc -v)?
And (for my own curiosity) which Linux distribution?

/
    Leif

