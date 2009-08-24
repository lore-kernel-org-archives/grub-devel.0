Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfZ8X-000065-8w
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 08:59:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfZ8U-0008U8-2H
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:58:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfZ8P-0008Pz-9o
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:58:57 -0400
Received: from [199.232.76.173] (port=51418 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfZ8P-0008Pt-7R
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:58:53 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:48261)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MfZ8O-0001UX-OS
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:58:52 -0400
Received: by fxm26 with SMTP id 26so1934366fxm.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 05:58:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=JVdvmQQH4vkYXZ8TT3LSdbfMOUqa26faggsJ5ykYMGk=;
	b=ed70sB+8xuoC7JErfuikcEq7wxebky6MCTp5bTchn3n3WU+F4sow7XdL3p8LX7WQRR
	8Z+bYhUrok5kFgIY4cNv6Sx5oD/EbbbT1pmucqqNm4QR22GaX5LkYCA96/AduTGwj0bA
	BiWIILQCU2zxvTGrSV6DLXb3WPfleicA68Vnk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=oO9YvWtOllzbq7yFJT08TnI1Q7BcvkowLoNPXux6TJCeqZ6gnTVgDbhRf2DF/luBgS
	PuLB7c3z/zJNkksIbORfaBHqRtkfWsStN1DjOzC+zFlFQBlJDJNN4RTUGpAmqroOiaE7
	kxJK0xY4gD35kaBLZeUVL5vtDdbiR7HPIDb5o=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.210.32 with SMTP id i32mr3258882fgg.60.1251118730697; Mon, 
	24 Aug 2009 05:58:50 -0700 (PDT)
In-Reply-To: <20090824115726.GA18956@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<20090823222745.GA25665@thorin> <20090824091109.GC11691@riva.ucam.org>
	<20090824115726.GA18956@thorin>
Date: Mon, 24 Aug 2009 14:58:50 +0200
X-Google-Sender-Auth: 37bf991ec710ff72
Message-ID: <a5d587fb0908240558q23408341r60d3f5bb4f93ae11@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Mon, 24 Aug 2009 12:58:58 -0000

2009/8/24 Robert Millan <rmh@aybabtu.com>:
> On Mon, Aug 24, 2009 at 10:11:10AM +0100, Colin Watson wrote:
>> > But in at_keyboard it's definitely possible (check how we handle e.g. =
CTRL
>> > or SHIFT keys).
>>
>> No, that code only spots make scan codes arriving after GRUB's terminal
>> starts up. AFAICS it has no way to tell whether e.g. Shift was held down
>> already when GRUB started
>
> Ah, you're right on this..
>
>> (except through the vagaries of key repeat),
>
> ..but on this too. =C2=A0Why not check for key repeat? =C2=A0The controll=
er generates
> them for all keys AFAIK.

..unless turned off in the BIOS (which some seem to allow).

Thanks

Michal


