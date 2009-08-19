Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdrgV-0003eI-9E
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:23:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdrgT-0003cg-P4
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:23:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdrgP-0003XE-3V
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:23:01 -0400
Received: from [199.232.76.173] (port=54469 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdrgO-0003Wl-Ub
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:22:56 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:33597)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdrgO-0008Ny-1E
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:22:56 -0400
Received: by bwz22 with SMTP id 22so4260156bwz.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:22:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=kJG+0nP9TSTX1zMnb3+gbINpOboGV57odsTg46CXeQA=;
	b=EOhMwVSnGKZ+yrynxWNZs1I0BS1isZrH7NqpP84O+cU4g+wak6C0HvhCNOhXvIUDem
	C4moqSNKl9aApeiUkBOXHNF9wyp5FOxnNgsFy+fq3psX3U04RrTvUy89KhREqEHqr/Wz
	qTJBuAgP74EP61GYPrv+PEojlm29bLSzDHP04=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=n8+aLuPBYftODtVY1EMesbmk1J11qvCSLk2sMdHUVBbt8h4im7+2Om2tE+4gf98wVO
	fHT90QFs7gSFt22Hcqn3+4IGlkB/p8Tld3192mYJYVDwNjhJVbJMlsAxH3CWBUDQ9Qa3
	Z0rimdKi42iu/KR4xKvJgz3GfUJcVye2JPGXg=
MIME-Version: 1.0
Received: by 10.204.160.90 with SMTP id m26mr911835bkx.63.1250713373713; Wed, 
	19 Aug 2009 13:22:53 -0700 (PDT)
In-Reply-To: <4A8C5CF7.9090408@duboucher.eu>
References: <4A8BDB5B.5000407@labri.fr> <4A8C2970.5070200@duboucher.eu>
	<d7ead6de0908191004o5b9ba94ia05319d81f1208a8@mail.gmail.com>
	<4A8C40CB.5020209@duboucher.eu>
	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
	<4A8C4F85.80102@duboucher.eu>
	<d7ead6de0908191228g7f1d30f7m474301616fe8539b@mail.gmail.com>
	<4A8C5CF7.9090408@duboucher.eu>
Date: Wed, 19 Aug 2009 22:22:53 +0200
Message-ID: <d7ead6de0908191322g2d00583el6d5087d24fe980c2@mail.gmail.com>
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
X-List-Received-Date: Wed, 19 Aug 2009 20:23:01 -0000

On Wed, Aug 19, 2009 at 10:13 PM, Duboucher Thomas<thomas@duboucher.eu> wro=
te:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> Vladimir 'phcoder' Serbinenko a =E9crit :
>> Could you please avoid using abbreviations. It's already hard to read
>> TPM specs because of their twisted terminology. If EKP is the key
>> stored in the TPM then manufacturer can keep a copy of public or
>> private key and nobody will notice.
>
> Sorry for the abbreviations. :|
> According to the specs, the private endorsement key must not come out of
> the TPM. Also, the pair has to be signed by the "manufacturer". If the
> manufacturer is not trutworthy, he can squirt the keys and then have a
> local copy of the pair. However, it's no use keeping this key since its
> only use is to generate AIK (one-time key pairs that are used to
> comunicate using HMAC).
>
There is a point in keeping them - remote atestation. Why do I need
manufacturer to sign my key?
>> By using this key you can prove manufacturer that you use the key he
>> burned in device it controls which opens the bad doors.
>
> Well, like in any security system, you suppose the system itself is
> secure ... which is not always the case, intentionnaly or not.
Even if you're in an insecure prison you're still in a prison.
>
> It's not against my words. I was telling that a malicious manufacturer
> can use a TPM to build a system where the BIOS is less likely to be
> modified. And if on top of this he uses this to protect the operating
> system ... These are use cases of TPM that _we_ don't want to see.
Unfortunately it's the cases it's designed for.
>
>> If you have tokens why do you care if attacker has your passphrase.
>> And just the keyboard input can contain a lot of valuable data itself.
>> Why do you suppose that attacker can stole the laptop but not the token?
>
> I'm not making any supposition, I'm making all of them. And I'm trying
> to reduce the different schemes an attacker could use. There is _always_
> a way to steal the secret. At least let's make it less likely to happen.
>
Without threat model we're speaking placebo.

--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


