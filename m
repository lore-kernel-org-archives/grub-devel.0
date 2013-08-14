Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V9buP-0000N7-KH
	for mharc-grub-devel@gnu.org; Wed, 14 Aug 2013 10:18:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59208)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9buE-0000L8-Hy
	for grub-devel@gnu.org; Wed, 14 Aug 2013 10:18:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9bu6-0003yf-5c
	for grub-devel@gnu.org; Wed, 14 Aug 2013 10:18:34 -0400
Received: from mail-wg0-x22d.google.com ([2a00:1450:400c:c00::22d]:33834)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V9bu5-0003yR-RU
	for grub-devel@gnu.org; Wed, 14 Aug 2013 10:18:26 -0400
Received: by mail-wg0-f45.google.com with SMTP id x12so7588704wgg.0
	for <grub-devel@gnu.org>; Wed, 14 Aug 2013 07:18:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=EnLb7OuGoVg4dpAH99MDCBcEEGOCpxCmD2v9TSXc8jY=;
	b=iOmGeISPf226UfmsTMzErvWArrysd0z64jyZNHiRknvL+yuCz7T9/WT+il1FnKOyDZ
	1siT3NIqODV4KxaHhvSAV8sU54ChH9/tclt+wpIxlEfdQlxCuo7ezuj8QJGZr8tweaWK
	BwJ21L55iJL9CaIs6VZoh5fWueSLXr/0NPTgkQP1Lb87DIFD7+WtyVaiZwSmRSpOaNaG
	XsmhQf8STZki1IKQ4VFKMqLn6jgDrzVBM/7jVkv649YXnYS6gR15YcKwmeKN0Y2xiDKG
	DkY4YWX72kNBzNbHKIhNpzXKsCYiI7vK6XRDvxlgoCoCOmYdNo/E51ZInEODiX5HUiC1
	YwyQ==
X-Received: by 10.180.189.37 with SMTP id gf5mr983001wic.31.1376489905045;
	Wed, 14 Aug 2013 07:18:25 -0700 (PDT)
Received: from [192.168.42.216] (223-226.197-178.cust.bluewin.ch.
	[178.197.226.223])
	by mx.google.com with ESMTPSA id nb12sm3335837wic.3.2013.08.14.07.18.22
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 14 Aug 2013 07:18:24 -0700 (PDT)
Message-ID: <520B91A6.1060507@gmail.com>
Date: Wed, 14 Aug 2013 16:18:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130630 Icedove/17.0.7
MIME-Version: 1.0
To: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
Subject: Re: Some questions about GRUB
References: <67BFA875989E5748A862DFF55409F2A21B0D8030@IRSMSX104.ger.corp.intel.com>
	<520B8F15.4080706@gmail.com>
	<67BFA875989E5748A862DFF55409F2A21B0D807A@IRSMSX104.ger.corp.intel.com>
In-Reply-To: <67BFA875989E5748A862DFF55409F2A21B0D807A@IRSMSX104.ger.corp.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22d
Cc: 'The development of GNU GRUB' <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 14 Aug 2013 14:18:43 -0000

On 14.08.2013 16:14, Stojsavljevic, Zoran wrote:
> Hello Vladimir,
>
> Could you, please, explain to me bit more how I can try with qemu? I am novice with GRUB, but lot of experience with Open Source.
>
There is qemu port of coreboot. I'd try with this.
> Zoran
> _______
> Most of The Time you should be “intel inside” to be capable to think “out of the box”.
>
> -----Original Message-----
> I don't see anything wrong with this. Have you triedit with qemu?
>
> Intel GmbH
> Dornacher Strasse 1
> 85622 Feldkirchen/Muenchen, Deutschland
> Sitz der Gesellschaft: Feldkirchen bei Muenchen
> Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
> Registergericht: Muenchen HRB 47456
> Ust.-IdNr./VAT Registration No.: DE129385895
> Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052
>


