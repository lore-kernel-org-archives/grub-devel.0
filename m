Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me2OX-0006Uv-Nt
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 03:49:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me2OV-0006Ud-My
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:49:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me2OT-0006Ty-I5
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:49:10 -0400
Received: from [199.232.76.173] (port=46952 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me2OT-0006Tv-EO
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:49:09 -0400
Received: from mx20.gnu.org ([199.232.41.8]:31894)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <hramrach@gmail.com>) id 1Me2OS-0002Sm-U6
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:49:09 -0400
Received: from fg-out-1718.google.com ([72.14.220.152])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Me2OS-0002Tq-8D
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:49:08 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1122737fge.7
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 00:49:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=frKbIN/H1WZcwQ3JvapHL/bkowRZrjqZM0pEWgPWhjs=;
	b=BBOMOBxvqCeyLsnogaK8nDWk3K1nziPVGi+3yyp3e0Z0QBVtTNqDUCjMWgerqnA0Sj
	Pu/KHdBoPLtBLi3DakowTliDDqCSjuUfvgZTEf3zk8vp341zVbbs9IHbqdJrxjLA1btp
	iVAnfthCRIMdWwl6cEGWSIyQqx7Qxil7+pWKg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=LFYRAXKa5kxmlUTvkAD1ZJSAMpsXxiJQ1oHjQsQfCimejI/eSEbto4rCv0V75nCxnQ
	ULR2puZzUSZD1tv9CtbapFg0mMYKSnVzWzydjcnzxYNQU6ZqzwXhOz9hDDg+16Yj5CHs
	G5oVNVSfL88tahVDmIn15xWJosxVwjPYds4Bs=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.249.30 with SMTP id w30mr4845025fgh.35.1250754546503; Thu, 
	20 Aug 2009 00:49:06 -0700 (PDT)
In-Reply-To: <200908200941.55245.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>
	<a5d587fb0908191221q119890fbr7d3bd904d0036411@mail.gmail.com>
	<200908200941.55245.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 09:49:06 +0200
X-Google-Sender-Auth: ddf116289f6f7172
Message-ID: <a5d587fb0908200049x6b666368v2130948b510d7627@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Thu, 20 Aug 2009 07:49:11 -0000

2009/8/20 Michael Gorven <michael@gorven.za.net>:
> On Wednesday 19 August 2009 21:21:28 Michal Suchanek wrote:
>> Tell me one technical benefit of TPM over coreboot.
>
> Coreboot doesn't provide protected storage of secrets (e.g. harddrive
> decryption keys).

TPM does not either at the time the BIOS is loaded. Remember, it's the
CPU what's running the BIOS, not the TPM chip.

Only after BIOS enables TPM or coreboot enables any crypto device you
choose you get any secrets or keys.

Thanks

Michal


