Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NjAzJ-0003Ha-36
	for mharc-grub-devel@gnu.org; Sun, 21 Feb 2010 07:32:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NjAzH-0003Gl-7b
	for grub-devel@gnu.org; Sun, 21 Feb 2010 07:32:39 -0500
Received: from [140.186.70.92] (port=58230 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NjAzG-0003G7-48
	for grub-devel@gnu.org; Sun, 21 Feb 2010 07:32:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NjAzE-00084C-D4
	for grub-devel@gnu.org; Sun, 21 Feb 2010 07:32:37 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:54120)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NjAzE-000846-6Z
	for grub-devel@gnu.org; Sun, 21 Feb 2010 07:32:36 -0500
Received: by fxm5 with SMTP id 5so1552420fxm.9
	for <grub-devel@gnu.org>; Sun, 21 Feb 2010 04:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=qfoA49cBt8oJLJKbCc80HtQ8iKxNmFSv4t1UKg4rSsI=;
	b=pxbwz+rY+i7M5dLsWmVfSlfLsCngFvsBp/jV/EgdkyfHVAuOKAVDgJQMCXj/WS7AfW
	HM/N9zqfRv/C6l+T5s1QNt7El1NUaHZMTqNlBK28iJrLQnJR4WL8PtgM4WZFekSXunOp
	y3aHQoFLfNtuefQEgaAZhK76BviS1DtaAurHw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=dNfjW0vqEcRjnUoRNP2ejGsadJvntCGjjD7xg6ghSEgIWb68C5C/tTvGvLBcWnNFd7
	+2Z5S8m0WT2biMOo5xsAiX6mvzhl7wAfQ5T572gqALwIxGe/bQHERmVZWBEXdE5DLVuR
	PthanlxqQO9zKXFKTCrUbdzYpTT7tezB/yiKI=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.133.141 with SMTP id 13mr1504370hbv.13.1266755555114; Sun, 
	21 Feb 2010 04:32:35 -0800 (PST)
In-Reply-To: <4B7FC1E1.9040703@gmail.com>
References: <28516313.21266477214420.JavaMail.root@wombat> 
	<4B7FC1E1.9040703@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Sun, 21 Feb 2010 13:32:15 +0100
X-Google-Sender-Auth: 8ebfd3ad0e285fdf
Message-ID: <a5d587fb1002210432i4b323661n73c0af39bf933523@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] search for partition using GPT GUID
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
X-List-Received-Date: Sun, 21 Feb 2010 12:32:39 -0000

2010/2/20 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> gburanov@gmail.com wrote:
>> What about this patch? It is possible to integrate it, at least in the e=
xperimental branch?
>>
>>
> I asked you for at least a usecase when it makes a difference but till
> now I've read only about theoretical advantages.

It has been explained that using the NTFS UUID is about equivalent of
using the volume label. If it is sufficient why are we using UUIDs at
all? We can use the much more readable labels everywhere and get rid
of those long and impractical UUIDs completely.

Thanks

Michal


