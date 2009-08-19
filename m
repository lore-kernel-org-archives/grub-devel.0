Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdqpe-0000us-0Q
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 15:28:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdqpc-0000sU-TL
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:28:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdqpX-0000cF-8E
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:28:23 -0400
Received: from [199.232.76.173] (port=52808 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdqpX-0000bt-1h
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:28:19 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:53378)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdqpW-0005Wj-IP
	for grub-devel@gnu.org; Wed, 19 Aug 2009 15:28:18 -0400
Received: by fxm26 with SMTP id 26so3698906fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 12:28:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=jDN23+CTZJiQRXoZCgmnasfTR6the+vnX+zDAhyGZ5Y=;
	b=Pvj2VLd0wzbkBq1jndUuisRDO+aDYMvNFre182uKLI/JCGnVpsVSCJzOas3kMadrBz
	YCMWh8L6W45TXxEtClprzC4KMPH9IihRX6oaFGNcg96MRkaOg3Aldyv1x9opK9JXoZJO
	EA9uUMW1MaXfguUY88oh5rBvY/F7IQeQEHppk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=GOJ6iXPfgjVGnBB3hlgubPQYl67vO+HBLNYulKQ6wfeWWPmqp107YEMC0QTFXdfz0B
	OqyDb+t+EPoZFjhdsVspQZ3iTuqpJmS0qqpz6t9OEfWTdZa8ePWfxbSfFbfQqY3u7aUK
	ctTSKkIWaQI4OeXx3vVf/U7BGE+6l7o+nDYFo=
MIME-Version: 1.0
Received: by 10.204.10.135 with SMTP id p7mr5276541bkp.69.1250710097151; Wed, 
	19 Aug 2009 12:28:17 -0700 (PDT)
In-Reply-To: <4A8C4F85.80102@duboucher.eu>
References: <4A8BDB5B.5000407@labri.fr> <4A8C2970.5070200@duboucher.eu>
	<d7ead6de0908191004o5b9ba94ia05319d81f1208a8@mail.gmail.com>
	<4A8C40CB.5020209@duboucher.eu>
	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
	<4A8C4F85.80102@duboucher.eu>
Date: Wed, 19 Aug 2009 21:28:17 +0200
Message-ID: <d7ead6de0908191228g7f1d30f7m474301616fe8539b@mail.gmail.com>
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
X-List-Received-Date: Wed, 19 Aug 2009 19:28:25 -0000

On Wed, Aug 19, 2009 at 9:16 PM, Duboucher Thomas<thomas@duboucher.eu> wrot=
e:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> Vladimir 'phcoder' Serbinenko a =E9crit :
>> But why does a third instance (manufacturer) need to trust my key?
>> Only one: he wants a control.
>
> I don't see where the TPME needs to trust the EKP in the specification.
Could you please avoid using abbreviations. It's already hard to read
TPM specs because of their twisted terminology. If EKP is the key
stored in the TPM then manufacturer can keep a copy of public or
private key and nobody will notice.
>
>>> Also, most of the time, the reset operation is disabled by the TPME.
>> This is a problem (again): you can't make TPM to behave like you want.
>
> Yep, but why would you allow reseting the EKP? You can reset everything
> else because you may need to, but it's no use reseting the EKP.
>
By using this key you can prove manufacturer that you use the key he
burned in device it controls which opens the bad doors.
>>> It _can't_ be used for other operations iirc.
>> Checking you use windows?
>
> Not the TPM, only a ***** BIOS and a ***** manufacturer (which can base
> their scheme on TPM). We saw this in the past, but we didn't needed a
> TPM for that, only human mind. :|
But TPM is designed to prevent BIOS modifications.
>> Why wouldn't he connect a hardware keylogger (price about $100,
>> reusable) or change keyboard firmware. Neither is detectable by TPM.
>
> Because sometimes the security isn't only reduced to a passphrase.
> Sometime tokens have their uses.
If you have tokens why do you care if attacker has your passphrase.
And just the keyboard input can contain a lot of valuable data itself.
Why do you suppose that attacker can stole the laptop but not the token?
>
>> I don't believe it to be wonderful in anything except giving
>> impression of security. Increase of $100 is a gain but if your data is
>> worth less than that your laptop will be stolen for hardware and not
>> data.
>
>> If this measure didn't come with the risk of losing freedom I would be
>> for its inclusion but with warnings in manual that it provides no real
>> security (I wouldn't have spend time coding it though, neither would I
>> have used it). But considering the price (freedom) I reject it.
>> You lose the freedom the moment when you go in prison cell and someone
>> is able to close it regardless whether he actualy closes it or not -
>> he has you at his mercy.
>
> Don't you think it isn't even worth working on?
If not the freedom concerns it could be fun coding. But IF.

--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


