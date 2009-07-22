Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTh1m-0000Vd-LO
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 14:58:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTh1l-0000VX-9d
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:58:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTh1g-0000VJ-Ch
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:58:57 -0400
Received: from [199.232.76.173] (port=56260 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTh1g-0000VG-8H
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:58:52 -0400
Received: from mail-px0-f193.google.com ([209.85.216.193]:59946)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MTh1f-0005Y9-Qc
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:58:52 -0400
Received: by pxi31 with SMTP id 31so279231pxi.14
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 11:58:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=VZqzq2aMDbffz/mKCtPe1EdyreNNMYXXtg0F7lrHdmc=;
	b=pRkPVUCoUB9PxcKteYvjAULOuiYGm1w4DrddIlmTPVQT6feKoztSv4AaRYHdPYUaYF
	Ckm//9DFemj0YoNp2pgIcCIX8U3/uQihPgpFxlksbt8cxob+ni3Aplk4B1D9K+WY1gZv
	HQl5HxoZ/her5VPfaxcXHXtUKCwXYlPZ64iOw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Mv2p3KhYcmDFr/y32qqfVlz4DTdUqT9QJu5kEkA1DCGch6Flr8zwJI6Tyv+fZoLPQ3
	FhtDRXTqlB4n9V/vQtRXBUFdUlHGNlBFu/zsIbcLTgx4N8zhm93Km06Ee43L2Kbdus29
	bWST+74VUF1VHB4LOTWsWyuvsj2+GXt5BlBvM=
MIME-Version: 1.0
Received: by 10.114.103.8 with SMTP id a8mr1004444wac.203.1248289130940; Wed, 
	22 Jul 2009 11:58:50 -0700 (PDT)
In-Reply-To: <20090722173324.GH8706@thorin>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<20090718191114.GK8867@thorin>
	<ca0f59980907181243r6fec6becl8042851e0c88f3b3@mail.gmail.com>
	<d7ead6de0907181259h3ef5436ala23e12110dccbfc7@mail.gmail.com>
	<20090718200529.GC14330@thorin>
	<ca0f59980907190241j5e123256x8634c020ddd93e00@mail.gmail.com>
	<20090722173324.GH8706@thorin>
Date: Thu, 23 Jul 2009 02:58:50 +0800
Message-ID: <ca0f59980907221158u48a3b4fcsd8e5f520319f13a6@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Wed, 22 Jul 2009 18:58:57 -0000

On Thu, Jul 23, 2009 at 1:33 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sun, Jul 19, 2009 at 05:41:04PM +0800, Bean wrote:
>> + =A0 =A0 =A0if (is_raid)
>> + =A0 =A0 printf ("raid mdraid");
>> +
>> + =A0 =A0 =A0if (is_lvm)
>> + =A0 =A0 printf ((is_raid) ? " lvm" : "lvm");
>
> Is there a better way to handle this? =A0Perhaps we could make the list
> newline separated instead of space separated and avoid the problem
> altogether.

Hi,

Actually, if we allows an extra space at the end of line, it can be
written like this:

if (is_raid)
     printf ("raid mdraid ");

if (is_lvm)
     printf ("lvm ");

The space is not visible, and ignored by grub-install anyway.

--=20
Bean


