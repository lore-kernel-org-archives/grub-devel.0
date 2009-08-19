Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdrzO-0003mX-AX
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:42:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdrzM-0003hT-O3
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:42:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdrzL-0003cQ-5n
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:42:32 -0400
Received: from [199.232.76.173] (port=58067 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdrzK-0003cE-VV
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:42:30 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:25563)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MdrzK-0003f0-Ia
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:42:30 -0400
Received: by fg-out-1718.google.com with SMTP id l27so818461fgb.7
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:42:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=JLF+4tlJwTLlooTmtJ3RdTkEM5nW7HsbPBOJa4Spvmk=;
	b=PlYEXTxe7pBQt7FXcM2TLGcyKFLnhReQvkV3MDnMV76mSIDVAJqZKXclhF390BizsX
	aiR9DA7WyX6w6QBEK+O1cczNHXOF4tmT4gAm0Ev2GEqBm7UKfwAAG8idk1OWmKPgfwTN
	F7xIPhUBbUunswFnBGQWEdc2DX6kOFVTJ2os4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=qdPtvME+bZAcd7qBntSBWJO05V+nsJxV1o6NI3QtVMqtgU5mvEES8htX8Vrx9t55YS
	C/ncE/roLyprQFx5EYgWrUyB6o9ue9ekWqsBkFbmT63EmzMprn+b5ylW8NRUGDfIQncj
	tzEAZVn6cc49WRqb3MFYxsutcjv+QNTk6N9rE=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.211.38 with SMTP id j38mr4502001fgg.26.1250714548481; Wed, 
	19 Aug 2009 13:42:28 -0700 (PDT)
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
Date: Wed, 19 Aug 2009 22:42:27 +0200
X-Google-Sender-Auth: a9542171f97c949e
Message-ID: <a5d587fb0908191342g6149980y29690c33edd6da2d@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Wed, 19 Aug 2009 20:42:32 -0000

2009/8/19 Duboucher Thomas <thomas@duboucher.eu>:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>
> Vladimir 'phcoder' Serbinenko a =C3=A9crit :

>> Without threat model we're speaking placebo.
>>
>
> Stoned Bootkit?

Coreboot can prevent that as well as TPM can.

Any threat model which shows the advantage of TPM?

Thanks

Michal


