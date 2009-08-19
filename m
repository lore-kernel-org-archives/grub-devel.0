Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mds1D-0008VO-N5
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:44:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mds1C-0008Sj-LK
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:44:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mds17-0008JO-Nr
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:44:25 -0400
Received: from [199.232.76.173] (port=43804 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mds17-0008Iu-Cg
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:44:21 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:44890)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mds16-00048d-NR
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:44:21 -0400
Received: by bwz22 with SMTP id 22so4273057bwz.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:44:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=BrISlqVo07Pxh9fInPhPTrPlKubAsVnqPhyE+1EBuyA=;
	b=Alfl6MiJ+e4SJ3y/dr8SKl+bOa1SQOOiQFutUbBC+Zrxbp6RoLwijXfH8Uu64uNRsM
	XEARrzJYQRbA1B8s2LfsC+kfBrofiT+eWpnc1PvuJfQ9dhj9FmSAVyBbRLQT+xwABjiJ
	fGW1Sf9sqVKhDK/vv0gKiFq8Rms2hN47guSKY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NmTtr7HSDFSOr6Rpk496KpTOf/nPooNK0337ArAbbTpX6JnuFOkhK2xQNkHBU+npgN
	TfGPfkdHRmYALk2uK2w8b/v3pS0urSbIcn1yQY5q3k6LRjlwXYhea6XKNJfAYMOaKIWU
	Tx4MyfryIyJBZmLhIVDax/sKnY5HWrj8Y+sXw=
MIME-Version: 1.0
Received: by 10.204.143.153 with SMTP id v25mr5360703bku.157.1250714658821; 
	Wed, 19 Aug 2009 13:44:18 -0700 (PDT)
In-Reply-To: <4A8C6293.7030102@duboucher.eu>
References: <4A8BDB5B.5000407@labri.fr> <4A8C2970.5070200@duboucher.eu>
	<d7ead6de0908191004o5b9ba94ia05319d81f1208a8@mail.gmail.com>
	<4A8C40CB.5020209@duboucher.eu>
	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
	<4A8C4F85.80102@duboucher.eu>
	<d7ead6de0908191228g7f1d30f7m474301616fe8539b@mail.gmail.com>
	<4A8C5CF7.9090408@duboucher.eu>
	<d7ead6de0908191322g2d00583el6d5087d24fe980c2@mail.gmail.com>
	<4A8C6293.7030102@duboucher.eu>
Date: Wed, 19 Aug 2009 22:44:18 +0200
Message-ID: <d7ead6de0908191344y2b9e59cfk26a69da6817c37dd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 20:44:26 -0000

On Wed, Aug 19, 2009 at 10:37 PM, Duboucher Thomas<thomas@duboucher.eu> wro=
te:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> Vladimir 'phcoder' Serbinenko a =E9crit :
>> There is a point in keeping them - remote atestation. Why do I need
>> manufacturer to sign my key?
>
> No, the endorsement key pair is not used in remote attestation. Only to
> generate one time key pairs for ownership operations.
> The signature proves that the key was generated within the manufacturer
> infrastructure, and not by someone else using a fraudulent key
> generator. If the TPM is enabled to, you can reset the endorsement key
> pair and generate a new one (you can also create temporary pairs iirc);
> the only thing you'll be missing will be the manufacturer's signature
> (but you can use yours if you wishes to).
>
But why can't I generate my keys on first use? Or why do I need
manufacturer's signature?
>>> It's not against my words. I was telling that a malicious manufacturer
>>> can use a TPM to build a system where the BIOS is less likely to be
>>> modified. And if on top of this he uses this to protect the operating
>>> system ... These are use cases of TPM that _we_ don't want to see.
>> Unfortunately it's the cases it's designed for.
>
> No, it was designed as an hardware-based security for data, not
> exclusively for going against the end-user.
They have to propose something to make people accept it.
>> Without threat model we're speaking placebo.
>>
>
> Stoned Bootkit?
Cold boot?


--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


