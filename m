Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MOg5J-0007Re-9g
	for mharc-grub-devel@gnu.org; Wed, 08 Jul 2009 18:57:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MOg5H-0007Qc-0Q
	for grub-devel@gnu.org; Wed, 08 Jul 2009 18:57:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MOg5C-0007LZ-Gt
	for grub-devel@gnu.org; Wed, 08 Jul 2009 18:57:50 -0400
Received: from [199.232.76.173] (port=36113 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MOg5C-0007LN-6X
	for grub-devel@gnu.org; Wed, 08 Jul 2009 18:57:46 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:37536)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MOg5B-0000UB-NI
	for grub-devel@gnu.org; Wed, 08 Jul 2009 18:57:45 -0400
Received: by ewy4 with SMTP id 4so6971180ewy.42
	for <grub-devel@gnu.org>; Wed, 08 Jul 2009 15:57:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=hosy2NfpUBBKi24M2vTSrCw5xggU9ACwnQrbprKylm0=;
	b=m+LDsqTASq2mD/X9krrh78OHU+Hmt5dv99WeSNTYsaZxaQ85NZPdaFWJsvHlFUhilu
	vn2RdAPybLGgZJgLyhxY1pNy1KUzIt7XhwSUewEivrBRG1lg/79EhVSRxiavi4x8+do6
	6H7ZS7u2+EJvxF2/b0ai/ckDyTmZwlY5wo160=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Cw7bPcTnnpC9Pb/i61+y/wUBTuh3865BvWs/j0877i67wowIBgDmbSsEdunzB5U8Px
	XHucFimFDoR3j/D49Jf+125ap8GcHxUEVEKZpNPB9vv1DS0pYVvgsgp/Aeaa+LBu94lk
	HcZQ2HT13B/8XWfE+dgW0NojmLZNg7i5hDMjU=
MIME-Version: 1.0
Received: by 10.210.88.3 with SMTP id l3mr45824ebb.82.1247093863451; Wed, 08 
	Jul 2009 15:57:43 -0700 (PDT)
In-Reply-To: <1247079070.26368.25.camel@mj>
References: <ca0f59980907080431v15d9e136t3c8d82f9592f1b5b@mail.gmail.com>
	<87ws6jntc3.fsf@xs4all.nl> <1247079070.26368.25.camel@mj>
Date: Thu, 9 Jul 2009 00:57:43 +0200
Message-ID: <d7ead6de0907081557k62f86742i27c7f0ee07746ea8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] New object format for grub2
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
X-List-Received-Date: Wed, 08 Jul 2009 22:57:51 -0000

On Wed, Jul 8, 2009 at 8:51 PM, Pavel Roskin<proski@gnu.org> wrote:
> Hello, Marco!
>
> On Wed, 2009-07-08 at 16:27 +0200, Marco Gerards wrote:
>
>> There is another problem with this: the maintainance burden. =A0People
>> know ELF, we have ELF and people will know ELF in the future.
>> Furthermore, as far as I am concerned, GNU/Linux is our main
>> platform. =A0I do not mind supporting windows or so and we can support
>> it in a sane way, but changing our binary formats for it is one step
>> too far for me...
>
> There is actually a maintenance burden that is caused by the need to
> support the ELF format. =A0We need to strip some sections from the module=
s
> for GRUB to process them correctly.
>
What about SELF? (coreboot format) If it's sane I would prefer to
share a format between these 2 projects.
> Support for "secondary" platforms means that the build system should
> recognize of compile tools to convert their native formats to ELF. =A0It'=
s
> more complex than having one converter for all platforms that is
> completely under our control.
>
> In addition to the problem on the core.img size, we have a problem of
> the size of all the core plus modules. =A0GRUB already barely fits the
> boot partitions on PowerPC, and it won't fit if yaboot is to be
> preserved. =A0Soon it will push the limits of a 1.44Mb floppy (without an=
y
> kernels, mind you). =A0And then there is an issue with writing GRUB on a
> ROM.
>
> I'm not exactly enthusiastic about another major change when we need
> stabilization, but the maintenance argument really doesn't apply here.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


