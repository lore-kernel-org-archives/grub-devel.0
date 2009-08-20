Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me4kX-0005SZ-5U
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 06:20:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me4kV-0005S8-SU
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:20:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me4kR-0005Qp-74
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:20:03 -0400
Received: from [199.232.76.173] (port=55016 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me4kQ-0005Ql-U8
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:19:59 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:57957)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Me4kQ-00088q-LC
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:19:58 -0400
Received: by fxm26 with SMTP id 26so4105210fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 03:19:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Lgr8vMoxvsFD3W4CjC5lCtCUDbdPvuo5wQ7FiPTPHvQ=;
	b=r8/XlALbXmRjGGp1iFLTp3KWy30vO6pBY73HC/xCsYxTKZ/b9/KmmHtf69q/yX5BZy
	ifTMAwsnbpu343ugwRSOKXsKEpXo/be5i3+AVp1UQebvnd2KFcWsCvnZJp4LnerUnY1v
	+KALyS9NTmZEDXJynkO5CFCS+uWB8UM7PIiW4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=j0FrylvHmtBsEk2TsIIGouNYqmWoT3s98OTNkYaYQxbiCdK2pxDKyCpFURV7DKek+J
	VUKqXn7iFknh6M4oBvRLADSt47Q38Mq+oGPG6dt1QSKgeDWlCSNfZAAZFXsWFYPIa4aY
	rXWMv/4VoxcEQ5YhKJ+Q19TCMREvsMSyhHtbc=
MIME-Version: 1.0
Received: by 10.204.143.144 with SMTP id v16mr5885434bku.167.1250763595141; 
	Thu, 20 Aug 2009 03:19:55 -0700 (PDT)
In-Reply-To: <200908200940.34656.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr> <4A8C6293.7030102@duboucher.eu>
	<d7ead6de0908191344y2b9e59cfk26a69da6817c37dd@mail.gmail.com>
	<200908200940.34656.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 12:19:54 +0200
Message-ID: <d7ead6de0908200319n1ca5c078gaeb0a59ffcfa81f0@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Thu, 20 Aug 2009 10:20:04 -0000

On Thu, Aug 20, 2009 at 9:40 AM, Michael Gorven<michael@gorven.za.net> wrote:
> On Wednesday 19 August 2009 22:44:18 Vladimir 'phcoder' Serbinenko wrote:
>> But why can't I generate my keys on first use? Or why do I need
>> manufacturer's signature?
>
> You don't.
Exactly. But signature is there which makes it possible to challenge
user to use TPM without owning the system. For user it doesn't matter
if key is signed or not. If TPM was supplied blank and the user could
generate keypair himself then if he doesn't want to use TPM he could
generate a keypair in GnuPG and noone would be able to distinguish it
from TPM key.
The owner would have a public key and he would know it's the key from
TPM because he himself generated and retrieved it.
But do manufacturers do it that way?
>
> --
> http://michael.gorven.za.net
> PGP Key ID 1E016BE8
> S/MIME Key ID AAF09E0E
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


