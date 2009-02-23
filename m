Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LbayP-0003Iw-1i
	for mharc-grub-devel@gnu.org; Mon, 23 Feb 2009 08:35:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LbayM-0003IV-AT
	for grub-devel@gnu.org; Mon, 23 Feb 2009 08:35:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LbayL-0003IJ-1e
	for grub-devel@gnu.org; Mon, 23 Feb 2009 08:35:49 -0500
Received: from [199.232.76.173] (port=44539 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LbayK-0003IG-Tr
	for grub-devel@gnu.org; Mon, 23 Feb 2009 08:35:48 -0500
Received: from fg-out-1718.google.com ([72.14.220.159]:45911)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1LbayK-0000y8-Bm
	for grub-devel@gnu.org; Mon, 23 Feb 2009 08:35:48 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1911482fgb.30
	for <grub-devel@gnu.org>; Mon, 23 Feb 2009 05:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=BF6SAg1bLDdTTH7z8088NFprbVexfw0LBSejssj7IGE=;
	b=ky4fLpQwQk/HYpJi1d74P5VnuqhKeEdRMkYw7k7TZySDGnrnX6ffnG9+2/hZOJUhy2
	08zx7EL2jYhzydoD3LFE4BWletWeG6q312fNvVmnT2+gzy3wLp6tk8cqgd5X65GR3FyL
	tO6LRDCl0FAWW+tEHvjGDG8lXQvpILHWZRgWE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=nbJawtVBfDLdUlI2tUrLRs7001z9bqSiV/Rtgcl0BiYyLKPEWTI0SYytEf1Bujh7/x
	piegvIqnxYVlx60doPPDRHGfjnMtMAaYIrP+OOsqSzhgumivPeDDGZay80kmlbvWy7Ds
	gGsZSCyX+BPCrw33daIcdXQABlIeMODvx7+Nc=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.59.2 with SMTP id h2mr2908369fga.30.1235396147055; Mon, 23 
	Feb 2009 05:35:47 -0800 (PST)
In-Reply-To: <acc911d90902221834u2221526bhb41ca43918fd7b0c@mail.gmail.com>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<49A00DB7.2080003@student.ethz.ch> <20090221143440.GA16682@thorin>
	<49A0170E.9040908@student.ethz.ch> <20090221200844.GC18492@thorin>
	<gnq9ai$1mq$1@ger.gmane.org> <49A11E82.2040909@gmail.com>
	<a5d587fb0902220649j68f5e3f0o532e8190d2fbb379@mail.gmail.com>
	<49A1705B.7030702@gmail.com>
	<acc911d90902221834u2221526bhb41ca43918fd7b0c@mail.gmail.com>
Date: Mon, 23 Feb 2009 14:35:46 +0100
X-Google-Sender-Auth: 13a15e0b77e76ce9
Message-ID: <a5d587fb0902230535n2c0de91ci5677a127078c8d3e@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: A _good_ and valid use for TPM
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Feb 2009 13:35:50 -0000

2009/2/23 step21 <flo@terrorpop.de>:
> This whole debate made read up a little bit on TPM, for example I
> checked http://www.osxbook.com/book/bonus/chapter10/tpm/
> (osx book is a very nice resource for mac/os x system internals)
> regarding tpms on apple hardware.
> Now contrary to what some outdated resources/rumours say, at least all
> newer intel mac don't include any tpm at all, the only thing that
> definitely did contain one were the developer boxes that were shipped
> to apple developer connection subscribers when the transition from ppc
> to intel started. Also, I can confirm this for my macbook air, neither
> the device tree inside os x or logic board photos from ifixit give any
> indication of a tpm chip, also all sources that don't rely on rumours
> confirm that apart from developer boxes intel macs don't contain one.
> You might say, now, how is that important? Well, I don't know about
> current i386/bios boards, for once because there are so many and
> because I don't intend to buy one in the near future, but how
> widespread is the use of tpm chips nowadays, especially considering
> the thing hardly counts as a new development any more? I think this is
> important to include in those ideologic discussions, especially cause
> if =C2=A0there is one company that I think would try to lock their hardwa=
re
> down as much as possible using something like a tpm, it's apple, but
> they don't. Also, all the annoying things like drm or this copy
> protection thing for displays (don't know what it's called atm, where
> all possible without a tpm.
> So, how widespread are builtin tpms for normal pc boards?
> As for osx86, they have a really old wiki page about tpm, but a
> current comment I found said more or less to patch a current version
> of os x to run on normal hardware you just have to "patch out efi with
> 1-2 nops and hardocde the fsb with another 1-2 nops"
> http://www.insanelymac.com/forum/index.php?showtopic=3D65786
> Just found this interesting ...

For PC boards it's easy to find ones that do include the chip and ones
that do not.

I cannot tell if the ratio is like 70:30 or 50:50 but both are common.
It seems the TPMs are used more by system integrators that build
complete PC systems than bulk part manufacturers (possibly because of
budget limits and low demand for the chips).

Most PC notebooks include a fingerprint sensor that is tied to a TPM
chip. At least the Windows drivers for the sensor usually require the
TPM drivers installed although I guess the sensor could be used on its
own. There are still many notebooks without a sensor but I have no
idea how many of them do include a TPM chip.

I have no idea why boards with TPM chips are shipped at all or if
anybody uses them for anything but the fingerprint readers.

Thanks

Michal


