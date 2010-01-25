Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZH0a-00039x-B1
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 23:57:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZH0W-00039X-FI
	for grub-devel@gnu.org; Sun, 24 Jan 2010 23:57:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZH0U-00039L-OT
	for grub-devel@gnu.org; Sun, 24 Jan 2010 23:57:00 -0500
Received: from [199.232.76.173] (port=38511 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZH0U-00039I-Ht
	for grub-devel@gnu.org; Sun, 24 Jan 2010 23:56:58 -0500
Received: from fg-out-1718.google.com ([72.14.220.159]:9459)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NZH0U-0003KJ-3a
	for grub-devel@gnu.org; Sun, 24 Jan 2010 23:56:58 -0500
Received: by fg-out-1718.google.com with SMTP id e21so231575fga.12
	for <grub-devel@gnu.org>; Sun, 24 Jan 2010 20:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=+cOSd8JYu/tiAgoFHBQfXPtAO3R32jfY+4StGB/DYDE=;
	b=dRiZzA/pADba5byI+JPiIn33XrOQJ1FoU8gqith0iyWzQg3MwFrnmtmLmqwlp++KeB
	gUe1hFz/qTu4jbeOyQFswnHO3V99wuWqT79xKoWoEQmKTmlWk8SN2+MM9LMySXtA2DPL
	0GUiP63iXX9YkS4IOrnasednUq1D27hFwkAjc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=tQTvIdf2xoolMJNNc9vuDralhr7e+OjMLQHi+K3XXZh6l314aTX3PfUYZZPC7rxj4O
	JylTr+zcOHpd/tmA9/RuAzgj6RBvoILTNWE7/U902XyfM8CwhnNjOmgrfqtV+09oKbTl
	sBNw9msV0AY0OuihEoD8U5LKfR74eiV2eSoXk=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.193.5 with SMTP id g5mr610164hbi.3.1264395417214; Sun, 24 
	Jan 2010 20:56:57 -0800 (PST)
In-Reply-To: <4B5CE810.7060407@gmail.com>
References: <20090804201512.GA15811@thorin>
	<d7ead6de0908170734w5d0bd66dqc01fd427bb76c4a@mail.gmail.com> 
	<d7ead6de0908231557k4d41cd6dh3aecb6167d4747ba@mail.gmail.com> 
	<d7ead6de0908240639we4c66eeuf6084153f53c7d94@mail.gmail.com> 
	<alpine.GSO.2.00.0908251335390.399388@oretfbsg.Jrfg.Fha.PBZ> 
	<d7ead6de0908251412we8e0d3fy7c7b79be2e8df90a@mail.gmail.com> 
	<20100122165300.GA14428@thorin> <4B59E869.700@gmail.com>
	<20100124204118.GA10054@thorin> <4B5CE810.7060407@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 25 Jan 2010 05:56:37 +0100
X-Google-Sender-Auth: 3525a702218cc46f
Message-ID: <a5d587fb1001242056k502b56d4u2969e9e7ff3c11b4@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] nested partitions
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Jan 2010 04:57:01 -0000

2010/1/25 Bruce Dubbs <bruce.dubbs@gmail.com>:
> Robert Millan wrote:
>>
>> On Fri, Jan 22, 2010 at 07:03:21PM +0100, Vladimir '=CF=86-coder/phcoder=
'

>> With this approach, the burden is no longer in GRUB. =C2=A0Then I don't =
care
>> how weird disk layouts can become, because GRUB doesn't have to probe
>> them. =C2=A0We can even support things like this if it makes users happy=
:
>>
>> =C2=A0(hd0,bsd2,msdos1,sun1,apple4,msdos1)
>
> Can you translate that. =C2=A0I don't understand.

It's pretty obvious. It's the first msdos partition inside the fourth
apple partition inside the first sun partition inside the first msdos
partition inside second bsd slice of the first harddisk.

Thanks

Michal


