Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrvPi-0000f5-0g
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 11:11:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrvPh-0000f0-3n
	for grub-devel@gnu.org; Sun, 27 Sep 2009 11:11:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrvPb-0000eg-OG
	for grub-devel@gnu.org; Sun, 27 Sep 2009 11:11:47 -0400
Received: from [199.232.76.173] (port=46067 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrvPb-0000ed-IA
	for grub-devel@gnu.org; Sun, 27 Sep 2009 11:11:43 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:38531)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MrvPb-0002BD-5n
	for grub-devel@gnu.org; Sun, 27 Sep 2009 11:11:43 -0400
Received: by pzk30 with SMTP id 30so1720096pzk.24
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 08:11:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=W7uZxRdssNa5SVWKw+Uovl2VmHQEt6QycdHFpMlMCoc=;
	b=rXOF83t53pA1xm5SOLNYze22eVjVmsoDKr9+TKL3d5xINcHLNBShZr3tP9Yba0fYZU
	Mde+5YzMMwTV75zEU3WnVfKVKxQPV0py2fdzkcG7g6qmIG0byhfW/Nkr3aSO7IqE/Pye
	jA8j/MHC7DQiyj+TS1ON5PwElCw5X6r9xrqF4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YD0RT1sfgS08pUCar9+6fbQcKYdBUDcGjFdXNGB8i30KMiX5AEZecsuBVz86BYwDuu
	SYnPij9YvKOXcURT9l3j5wyg4QzezAI5jFNu2p0RAcjufc7JDh1xBVPST+X0iZrvRC5z
	21rpdajnmB+Jsr6hHAR1aYEw5tD/RHKCr1ufY=
MIME-Version: 1.0
Received: by 10.140.185.14 with SMTP id i14mr89411rvf.281.1254064301114; Sun, 
	27 Sep 2009 08:11:41 -0700 (PDT)
In-Reply-To: <4ABF6203.1040009@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>
	<4AB92F99.3020302@zbh.uni-hamburg.de>
	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>
	<4ABBBC1B.7020102@zbh.uni-hamburg.de>
	<4ABE0A5A.7020709@zbh.uni-hamburg.de>
	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
	<4ABF4F23.1010506@zbh.uni-hamburg.de>
	<a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>
	<4ABF6203.1040009@zbh.uni-hamburg.de>
Date: Sun, 27 Sep 2009 23:11:41 +0800
Message-ID: <ca0f59980909270811s65329138p582754540f5c5903@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 27 Sep 2009 15:11:49 -0000

On Sun, Sep 27, 2009 at 9:00 PM, Stefan Bienert
<bienert@zbh.uni-hamburg.de> wrote:
> For me, the screen freezes, so graphics seem not to be cleared.
>
>> I could perhaps try the efi graphics driver on some iMacs later
>> this/next week (depending on the location where you are reading this).
>
> That would be nice. I use Bean's repository.

Hi,

Most likely it doesn't get the frame buffer address right, so screen
is written to somewhere else, this also consist with the fact you
don't see any console output until x starts.

BTW, when you use the linux command, it should show some line about
detected video card info, can you paste it here.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


