Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWHob-00051F-OH
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 02:16:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40440)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWHoY-00050d-U4
	for grub-devel@gnu.org; Wed, 25 Jan 2017 02:16:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cWHoY-0003D8-05
	for grub-devel@gnu.org; Wed, 25 Jan 2017 02:16:18 -0500
Received: from mail-ua0-x229.google.com ([2607:f8b0:400c:c08::229]:35283)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cWHoX-0003D1-Qk
	for grub-devel@gnu.org; Wed, 25 Jan 2017 02:16:17 -0500
Received: by mail-ua0-x229.google.com with SMTP id y9so153716957uae.2
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 23:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=fAQLEO3BRdprZX8MKkCr52oA+fggol9fwYo9+2e4ZnE=;
	b=LCfjaU5Uq8zju/mtXoJaIlMr5cl6wUYdF3kj5msY0V7B8JTrUwOKOpkgMdFhQTH6A8
	38azSX6cYpdskXshZbeGNbrauRn6/GXhuYHsa0wsaH+x1S3yCufzi/3VLUVj2x7DVqSa
	hXgqKFMP25+xBS6jdA1nbj3QEXEKjiItVx5zI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=fAQLEO3BRdprZX8MKkCr52oA+fggol9fwYo9+2e4ZnE=;
	b=PXQvK+XPDEdhOQWjaxIvyt03zOFChuhfvwinj5vGNqh9pROo3Uan73HT4nKEq+fsD2
	BtjGCmecFaWcLIjWyZLAC8mSaExOfJ9QAgYnX+OIdJabr/wddKTy8pwyy/PJmmiy0Ue5
	0caegH9aBX0+Sa+uOojhi4ub+kYEsLX6TC2D0CtO2Z6C/nKHkjb0N5Mxtcpd7TWiQJEk
	fMB4zbBz+jWaQ5gcV8ZnDEPPRSpXL14aIC1BTaMFVTdWZXluHgvXEdR+Xw2nE07ybDSH
	APc3HMynsjhP5MPD+NJjnSnU2siAJNFBEmqeJOiMjamVddOut0yul4gMtZoDablNOVli
	Fd7g==
X-Gm-Message-State: AIkVDXI/59hp9HaTOtnln/kiuhqBv27KYY1PiqaR1xaGj+k/52mwTwFJAdi4NprtrRqRp5kT0Agw4jooDtOtd3Ae
X-Received: by 10.176.5.134 with SMTP id e6mr20425608uae.108.1485328577243;
	Tue, 24 Jan 2017 23:16:17 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Tue, 24 Jan 2017 23:16:16 -0800 (PST)
In-Reply-To: <CAA91j0WLKLSFnGzOnuEvV5N9ec3LLxv0bUYTdkbZjSac+nmVsw@mail.gmail.com>
References: <20170124003601.24612-1-mjg59@coreos.com>
	<20170124003601.24612-5-mjg59@coreos.com>
	<411c7ef8-85a2-afd8-7446-0fd8d3d98616@gmail.com>
	<CAPeXnHvEWz_3Dwmkqn+y3SBRKuQB=SdBK+4x-NmZnc1LbGagJA@mail.gmail.com>
	<f3b6b1cf-5266-de41-6956-156671776404@gmail.com>
	<CAPeXnHsLX8G+YmFm_XrgxiZKjkZ0RR8TKZ2bMqunft4RerofCw@mail.gmail.com>
	<a0381e34-c561-e5a7-459e-68cc49f0435a@gmail.com>
	<CAPeXnHuMxXqHDs3W_HoFvsJVNBMYjGqp+UgGL7j5SRwSBnzx6w@mail.gmail.com>
	<CAA91j0WLKLSFnGzOnuEvV5N9ec3LLxv0bUYTdkbZjSac+nmVsw@mail.gmail.com>
From: Matthew Garrett <mjg59@coreos.com>
Date: Tue, 24 Jan 2017 23:16:16 -0800
Message-ID: <CAPeXnHvdiFSV39LhHbLKsZghm-2rVMu-as7fmeuZKJbXq4JiyA@mail.gmail.com>
Subject: Re: [PATCH 4/4] Allow protocol to be separated from host with a
	semicolon
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::229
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
X-List-Received-Date: Wed, 25 Jan 2017 07:16:20 -0000

On Tue, Jan 24, 2017 at 10:56 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> On Wed, Jan 25, 2017 at 7:25 AM, Matthew Garrett <mjg59@coreos.com> wrote:
>> If prefix isn't set then won't bootfile be interpreted as the device plus file?
>>
>
> No. That would mean "parsing URI" that I mentioned.

My experience is that configfile (http,example.com)grub/config works
as you'd expect it to, and that set
endpoint=$net_efinet0_dhcp_boot_file; configfile $endpoint does the
same. Am I hitting some corner case where things are being incorrectly
parsed and so giving me unintended functionality?

>> We need the ability to pass port as well, so that would still be insufficient.
>
> Good. So start with design proposal that is extensible enough.
>
> But TBH - all of this can already be implemented using grub scripting.
> Use custom DHCP options or parse bootfile using regex. No code changes
> is needed - we support generic scripting for a reason.

How are custom DHCP options handled? I can't find anything in the
documentation about them being interpreted, and a quick look at the
code only shows it setting known variables.

