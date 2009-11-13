Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N90u4-0007dW-Bc
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2009 13:29:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N90u2-0007a6-Gk
	for grub-devel@gnu.org; Fri, 13 Nov 2009 13:29:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N90tx-0007VZ-JW
	for grub-devel@gnu.org; Fri, 13 Nov 2009 13:29:45 -0500
Received: from [199.232.76.173] (port=44612 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N90tx-0007VL-FW
	for grub-devel@gnu.org; Fri, 13 Nov 2009 13:29:41 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:52402)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shaposhnik@gmail.com>) id 1N90tx-0007mJ-82
	for grub-devel@gnu.org; Fri, 13 Nov 2009 13:29:41 -0500
Received: by yxe29 with SMTP id 29so3770709yxe.14
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 10:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=VIV9Caeb69lMLwi3abV7Jx9TfiihKSah6rvNEqjjuq0=;
	b=kbPznM2JKK+AjMJjQnMh9waARUlECCUd2B2oR4moT2MSXF/PT1YXrX82YrEqZPu+7k
	ApuE61j5/WCZQSPT13vLCEn1yOiCrGasPL7AseD6Vj8JvpYSpUc3BSIRheL0YjQYBLKh
	XLauy3oStSsPeWq+c4Psef4JcrS2kx7XGHnpk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=vYoC2nTUR9po7377a0U23G1NnTCtzPc1LYAnggfvuJHwVULIGpPNOZHV8o26CrKQjR
	EEP6nDfBicUeSDOrG8lIuEe0A415MPHvXhkG9/6xXftcg4pjf26s+4xbb5Ixr2IoYllv
	JOjYLxDzuylYCgw4MrgPl64TPT0xYrnRpkte0=
MIME-Version: 1.0
Sender: shaposhnik@gmail.com
Received: by 10.150.45.36 with SMTP id s36mr8399660ybs.334.1258136978723; Fri, 
	13 Nov 2009 10:29:38 -0800 (PST)
In-Reply-To: <ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<20091112103856.GA27359@thorin>
	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>
	<4AFD48DA.2050903@gmail.com>
	<e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>
	<ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>
Date: Fri, 13 Nov 2009 10:29:38 -0800
X-Google-Sender-Auth: 3de591b71ff781f4
Message-ID: <e763acc10911131029g1c698b6ckd5d894036af047cb@mail.gmail.com>
From: Roman Shaposhnik <roman@shaposhnik.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Roadmap for LUA support in GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Nov 2009 18:29:46 -0000

On Fri, Nov 13, 2009 at 10:12 AM, Bean <bean123ch@gmail.com> wrote:
> On Fri, Nov 13, 2009 at 11:34 PM, Roman Shaposhnik <roman@shaposhnik.org>=
 wrote:
>> A scripting language that is actively maintained and used for writing ex=
tensions
>> to GRUB. My original understanding was that Lua would fit this descripti=
on,
>> now it seems that it was more like an odd experiment in GRUB trunk.
>>
>> IOW, at the moment -- if I need to script GRUB my only portable choice w=
ould be,
>> unfortunately, its internal shell. With the current state of things I
>> can't rely on
>> Lua always being there for me.
>
> Hi,
>
> I like the LUA language, actually It's me who add it in the first
> place. Some of =A0the purpose is detection of OS items at runtime, and
> interaction with graphic menu system. =A0And honestly, I'm not happy
> with it being removed from main repository as this make it harder to
> maintain.
>
> But no worry, I've created a fork project BURG that contains some
> brand-new features, the LUA engine will be added back soon.

Perfect! Thanks a million for chiming in -- that's exactly the kind of
information I was looking for.

Thanks,
Roman (switching from grub-devel to burg-devel...)


