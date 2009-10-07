Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MvWDS-00042R-UQ
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 09:06:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MvWDP-0003zG-VT
	for grub-devel@gnu.org; Wed, 07 Oct 2009 09:06:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MvWDK-0003wa-Qf
	for grub-devel@gnu.org; Wed, 07 Oct 2009 09:05:59 -0400
Received: from [199.232.76.173] (port=36299 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MvWDK-0003wL-Ej
	for grub-devel@gnu.org; Wed, 07 Oct 2009 09:05:54 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:43917)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MvWDJ-0000T6-Vm
	for grub-devel@gnu.org; Wed, 07 Oct 2009 09:05:54 -0400
Received: by bwz20 with SMTP id 20so4602605bwz.42
	for <grub-devel@gnu.org>; Wed, 07 Oct 2009 06:05:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=XMe2/6bp0Mow8SQHmSWvPsx5tZQ0eIIkN7mYTR7d4uU=;
	b=HaI8ixcLnti/4OdloDSsinMNmzBoHazIBByFrUQV+eHkZT8QuhsQ9gsVm4bXQHBByF
	2p2YWh88F+9ffJgM+DtPUAMbz6n6zMEOajZwY7/uFdEzEQTTLQesGtjV9zzCpMl6ZvOY
	nmOGSpzUeIMtWBFCjFyGnTh4NVfAOewg+PqhQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=W37xVls7g9aHEQI0HF+T0C4Yt/c7IpTXeitS7JijvO7MLtZzA388TuSWSVUlUAiG31
	l8ZqYjSHxYXtJzq+gbrpO89szhmbHbb3JcughYi46ZySOfDrLcW4zVcvrwdzblpJZK9h
	V8SVbIIw34IuT8WQQzJuP2OUcfI+MrhbpRfjM=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.204.48.131 with SMTP id r3mr6218020bkf.195.1254920751331; Wed, 
	07 Oct 2009 06:05:51 -0700 (PDT)
In-Reply-To: <ca0f59980910070357w3fe3814ek2713d153e26d996d@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910060408j5546d7eay4c1472b60b80cb85@mail.gmail.com>
	<a5d587fb0910060446p3f0feac3raf84da6ce1957b33@mail.gmail.com>
	<ca0f59980910060614p51e4b9a8x6b58e22c4284cbb9@mail.gmail.com>
	<a5d587fb0910060818i42757528w73f47d3f8bacce20@mail.gmail.com>
	<ca0f59980910060935y29d585bexbb8658c3dede66f5@mail.gmail.com>
	<a5d587fb0910061516p26f52c36s422622430b23080f@mail.gmail.com>
	<ca0f59980910062305o172369f6y62850882d28d2d85@mail.gmail.com>
	<a5d587fb0910070154o4f91a7efl23b036bb53e561e2@mail.gmail.com>
	<ca0f59980910070357w3fe3814ek2713d153e26d996d@mail.gmail.com>
Date: Wed, 7 Oct 2009 15:05:50 +0200
X-Google-Sender-Auth: 924efd0524402394
Message-ID: <a5d587fb0910070605n2257a457xb5babfafde8c6a6c@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Wed, 07 Oct 2009 13:06:00 -0000

2009/10/7 Bean <bean123ch@gmail.com>:
> On Wed, Oct 7, 2009 at 4:54 PM, Michal Suchanek <hramrach@centrum.cz> wrote:
>> This might make switching the direction of a panel more difficult but
>> there may be other issues. Either way the method with margin does not
>> work either.
>
> Hi,
>
> The latest version should work now, although there is a small issue,
> the margin_*, padding_* property only works for panel widget for now,
> so you should replace padding_* of the term with margin_* of parent
> panel.

Yes, spacing on panels should be sufficient.

Terminals probably would not have borders and such anyway.

Thanks

Michal


