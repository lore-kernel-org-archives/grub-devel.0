Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMmfT-0004iZ-N7
	for mharc-grub-devel@gnu.org; Fri, 03 Jul 2009 13:35:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMmfR-0004iN-UV
	for grub-devel@gnu.org; Fri, 03 Jul 2009 13:35:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMmfN-0004hn-2i
	for grub-devel@gnu.org; Fri, 03 Jul 2009 13:35:21 -0400
Received: from [199.232.76.173] (port=43901 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMmfN-0004hk-09
	for grub-devel@gnu.org; Fri, 03 Jul 2009 13:35:17 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:35075)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MMmfM-0001XL-G3
	for grub-devel@gnu.org; Fri, 03 Jul 2009 13:35:16 -0400
Received: by ewy4 with SMTP id 4so3071971ewy.42
	for <grub-devel@gnu.org>; Fri, 03 Jul 2009 10:35:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=KZ32DpJrFxO+GZDRcqA9VF3lHNO+s77vID+Oa7MzPOk=;
	b=H+9Iut6GVJmJjiqfYmw0meGaduYZ8x99bDBse7f7kmldiXj0hyIqfkKHlWb6mgPB5y
	EL+u1Vd2b8NvIP4FPZIxnMSE4lT/rd2LL0LVcDSnEe6WImz+T0qemLT09QbpOmldF1xK
	nc/L2FJh8Ju7ioCukF/POGzJ/S+ZxIT+rF5sA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NF1GYD7RTINhTkK2QmQ4d/ZZD6zcM0KH3CNYOOZcdvlZ0OjtE1GfHn7mxknJkrx046
	cJfWtGMd9s9ZoSTc4vbhW48+6Rbtz9nPKmHO2xa5QcqVB51mjAiTqp9GqQZ/cj+uT1nO
	PqWWknzMr41IpGc9l4Bp3KtC2iItrjjA+6Vec=
MIME-Version: 1.0
Received: by 10.210.35.10 with SMTP id i10mr1918318ebi.93.1246642515649; Fri, 
	03 Jul 2009 10:35:15 -0700 (PDT)
In-Reply-To: <1246641749.29642.21.camel@mj>
References: <d7ead6de0907021402w47d48021w13e72fa59d8ecd2f@mail.gmail.com>
	<1246572485.20370.77.camel@mj>
	<d7ead6de0907021629x770402f1pf55472581bc42049@mail.gmail.com>
	<1246641749.29642.21.camel@mj>
Date: Fri, 3 Jul 2009 19:35:15 +0200
Message-ID: <d7ead6de0907031035o5a0f88e8o77912c7d8ead50d9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Absence notice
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
X-List-Received-Date: Fri, 03 Jul 2009 17:35:22 -0000

On Fri, Jul 3, 2009 at 7:22 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Fri, 2009-07-03 at 01:29 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
>> > It doesn't apply in loader/i386/pc/chainloader.c at all.
>> Ok, I'll rediff.
>
> Take your time.
>
> Actually, the chainloader patch refers to "disk->parition" (misspelled
> "partition"), so i doubt that it was even compile tested.
My bad. Normally I test my patches and perhaps I just compiled wrong
directory (I build externally and may have forgotten configure). I
don't remember what exactly happened but I clearly did a big mistake
/me feels ashamed
>> > I don't think
>> > there are any objections against supporting nested partitions.
>> Yes but I thought someone may have comments like "let's shave ths part
>> from the kernel". The patch doesn't increase the core.img because
>> increase of kernel size is compensated by pc.mod/bsdlabel.mod split.
>> It the cases when bsdlabel.mod is used usually no modules like raid or
>> lvm are used
>
> Such objections may be raised once there is a patch that compiles.
> Distributors must consider worst case scenarios.
>
If worst-case scenarios don't fit into mbr gap we may consider another
approaches
1) progressive loading (e.g. FS-parsing bootsectors in worst case
bring some kind of stage1.5 back)
2) replace lzma with xz
3) use another embedding areas. E.g. lvm has to divide PV in PE of
equal length. This often results in last block of space being smaller
then PE. This space is reported by pvdisplay as unusable and we may
use it w/o problems. I'm not an lvm expert though so don't rely on my
word

> OK, good to know.
Well it's still a considerable effort but not as hge as implementing
TCP/IP stack from scratch



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


