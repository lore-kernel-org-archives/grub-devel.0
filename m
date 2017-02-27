Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciLZU-0001br-KM
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 08:42:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53253)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciLZS-0001ZZ-5x
	for grub-devel@gnu.org; Mon, 27 Feb 2017 08:42:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ciLZR-0001Z3-Ex
	for grub-devel@gnu.org; Mon, 27 Feb 2017 08:42:34 -0500
Received: from mail-qk0-x236.google.com ([2607:f8b0:400d:c09::236]:35270)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1ciLZR-0001Yz-AU
	for grub-devel@gnu.org; Mon, 27 Feb 2017 08:42:33 -0500
Received: by mail-qk0-x236.google.com with SMTP id u188so96798947qkc.2
	for <grub-devel@gnu.org>; Mon, 27 Feb 2017 05:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=6N9PdfIbUhPqK//3grtT5uyD9ampXn4ERIKIewNa+Qw=;
	b=e8pnOI8tGxNFRzhxH1GoUBicuqA+0mUx+LFacF2rhSEQLtrGe282O4ok0M6VpbtwaN
	FuO0nnaPIzrhRZPBfECMcfRQAfCxfDMcOIz8J5AHyuBQhhm2E7YpZ2WFLmV2jZpSux3j
	mFG9os0gbPu9mqIkmIGXLFWEiYKIKryMvSCS3z33yYJvEOOgp57R7xlAgLVxTa1+5FJu
	e4u2KhQL2ie17XDOYFbOAfVKVJT8kWTKAsaPi3+TS32TsyWfhN/m7vNqtPx3pDcDOqfY
	8JoeTuW9/KXdjLPxolFTU4llpfNU2sJPZUf/403oMeKr5gi5oKACmlwttm9gWH9l3itC
	wTtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=6N9PdfIbUhPqK//3grtT5uyD9ampXn4ERIKIewNa+Qw=;
	b=bOhybvX5/jpVLqLtw+e3D6fI8yfkuwNct2/jc8fwyOAmd9L3fGwALKRroX44us9oTw
	7olh2LvvVI9VhYwnybg/TfiNW6rmSq+eW359ZtHNMpT1PSlczXcLsN8wqcx8XpxkTpCR
	c/EYvjIY9xX392BoSEv419s6TtihMGGoQ/GOH5+jYc4WBHhGu2870ZJuEQbQh8I1sWSB
	NJ1c2u/9MYzWgotUYnvJxjpSSSxwqGGNz69NWeVFs6jXer8QdMSucUsC6JId5KbjicDn
	pVDyZyYCkVfbZJtfj+y0hhAfH8W5KDMSigbB/E3/1WZTkTGw8puE5t/e3HFAznRaTHHv
	Zdrw==
X-Gm-Message-State: AMke39nNQt/Cezs3toH+NMol6jDV4c06dc0hCbQC45w5HYMPYHfA0sN0mm4VSG37I/rqao8KtSAP9ztJaR48aw==
X-Received: by 10.55.88.195 with SMTP id m186mr15553184qkb.173.1488202952609; 
	Mon, 27 Feb 2017 05:42:32 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.41.131 with HTTP; Mon, 27 Feb 2017 05:42:32 -0800 (PST)
In-Reply-To: <229125734.2281203.1488194973248@mail.yahoo.com>
References: <1736729449.4676062.1487865639993.ref@mail.yahoo.com>
	<1736729449.4676062.1487865639993@mail.yahoo.com>
	<229125734.2281203.1488194973248@mail.yahoo.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Mon, 27 Feb 2017 16:42:32 +0300
Message-ID: <CAA91j0W++RPBGF3f67=8q7W06RqT8p9ox2mLxeRfBMraNCRhcg@mail.gmail.com>
Subject: Re: Loading DSDT table using 'acpi' or some memory write command?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::236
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
X-List-Received-Date: Mon, 27 Feb 2017 13:42:35 -0000

On Mon, Feb 27, 2017 at 2:29 PM, Nando Eva <nando4eva@ymail.com> wrote:
> @Andrei Borzenkov, I've confirmed that any of the following do not alter the
> Win10 DSDT table across numerous Macbooks and my Dell E6540.
>
> acpi dsdt.aml
> acpi --load-only dsdt dsdt.aml
> acpi -2 dsdt.aml
>
> Followed by:
> chainloader /efi/Microsoft/Boot/bootmgfw.efi
>
> Clover has a DSDT override function and using it works on my Dell E6540.
> However it does it by writing to the UEFI firmware volume, which for
> Macbooks, has had one test instance of bricking the system.
>
> Any chance of a simple  'load_dsdt [file]' command that acquires the
> in-memory DSDT table address, checks it's size, then overwrites it with the
> file name specified if it's the same size or smaller?
>

That's more or less what grub tries to do. We cannot really overwrite
ACPI tables because they may be located in read-only memory, but it
attempts to create EBDA and place new RSDP there and update EBDA
address as well as update RSDP pointer in EFI system table. I would
suggest trying to load something else (like Linux) and check whether
it sees new or old table.

