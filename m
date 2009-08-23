Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAvm-0000vq-OZ
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:08:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAvk-0000s9-9x
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:08:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAvf-0000kP-Bw
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:08:11 -0400
Received: from [199.232.76.173] (port=50967 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAve-0000jY-Ng
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:08:06 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:61106)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfAve-0007Ja-11
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:08:06 -0400
Received: by ewy7 with SMTP id 7so1704069ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 04:08:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=0YR+waBZT5MFLkdUOsJAz5O6B/jhSOIh1a5YIs3VUBM=;
	b=NwTPw2h1VnDiGi2Y3do4o0oSW6bdJa3wIpc+golh5Y1uLqOqkanZ7JyZsVnOZyXuEe
	75TUB9BeuFH5kOO/7BWUt8j10942GLKJQi1KF/qM9S63jrm9bx6+j00JwcL+NZsLaPRU
	QNQnawEnw2n29w9T50xHVmhitMZyk+ByzrEwA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=fTueyA6BYWT7xM8+8hwJq+jDFM8OPfHqUNUvOAni6KQTxepXwyBibM6oZAmkligMdC
	cE3yyrvVEYHu+tb8ZBEYJZ2GTuXBhbz4bL1K/d3KyB6NteuY6kkZvkIvsjxb5J3gJaM6
	ee4Z7Dvd3hqS43rRpfcZ0h84go+q9/hYR0vJI=
MIME-Version: 1.0
Received: by 10.210.133.17 with SMTP id g17mr3812167ebd.9.1251025685381; Sun, 
	23 Aug 2009 04:08:05 -0700 (PDT)
In-Reply-To: <20090823105025.GH4130@thorin>
References: <20090822061012.27118.55715.stgit@ct.roinet.com>
	<20090823105025.GH4130@thorin>
Date: Sun, 23 Aug 2009 13:08:05 +0200
Message-ID: <d7ead6de0908230408h2c23bb01q83bff9466a96d21a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Clean up struct grub_module_header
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
X-List-Received-Date: Sun, 23 Aug 2009 11:08:12 -0000

On Sun, Aug 23, 2009 at 12:50 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Aug 22, 2009 at 02:10:12AM -0400, Pavel Roskin wrote:
>> +enum
>> +{
>> + =A0OBJ_TYPE_ELF,
>> + =A0OBJ_TYPE_MEMDISK,
>> + =A0OBJ_TYPE_CONFIG
>> +};
>
> Do we actually use OBJ_TYPE_CONFIG ? =A0I think it's there in the framewo=
rk,
> but we don't provide any means to use it. =A0Instead, grub-mkrescue puts =
grub.cfg
> in the memdisk filesystem.
>
> Does it even make sense to support this object type? =A0AFAICT the situat=
ion has
> been like this for a long while and nobody complained.
>
Actually OBJ_TYPE_CONFIG is useful and it provides a way to execute a
file with rescue parser before other parsers are available. It's
useful to find root in special configurations. One of my TODO items is
to replace (UUID=3D...)/ syntax with using search command based on this
feature
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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


