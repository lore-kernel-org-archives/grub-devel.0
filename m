Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I4xSO-0006fB-KH
	for mharc-grub-devel@gnu.org; Sun, 01 Jul 2007 07:19:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I4xSM-0006eu-Ib
	for grub-devel@gnu.org; Sun, 01 Jul 2007 07:19:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I4xSK-0006eg-Mt
	for grub-devel@gnu.org; Sun, 01 Jul 2007 07:19:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I4xSK-0006ed-IB
	for grub-devel@gnu.org; Sun, 01 Jul 2007 07:19:04 -0400
Received: from ug-out-1314.google.com ([66.249.92.171])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <adrian15sgd@gmail.com>) id 1I4xSJ-0002IZ-RI
	for grub-devel@gnu.org; Sun, 01 Jul 2007 07:19:04 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1317539ugf
	for <grub-devel@gnu.org>; Sun, 01 Jul 2007 04:19:02 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=b+0bdc21fTYWN12pSWjeon5KK9+d1z5favorXgPpLWbQNLRvuKjg+OAphYt4ahW5HAAfn4sfiwLVsAI1/gI+4QVAoSgJG3tSHBWwi8XpRp3KhX1gMEc0uWAfbAk4wZqBgTcOUPEkx3OSElBKVDNioy+ELg7SChnoVE2zvDxYdUw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=PDt5hB6VMaEXbaLwQmkw6zEMhleD7YauGHF5YqIbj1LNTDjl2WPskBWPKStutNaYK56jNwuWyEMVJ23vBKj5vNTxmLvEMS/EzzKM+ALq+JTD6Va2Vtd+e6hlhimhYom+qFJfzH76G09L11/sdMBQ9FaiGra5dncixWohGtRfdSg=
Received: by 10.82.162.14 with SMTP id k14mr10505627bue.1183288742193;
	Sun, 01 Jul 2007 04:19:02 -0700 (PDT)
Received: from ?192.168.1.8? ( [81.36.4.195])
	by mx.google.com with ESMTP id d24sm22394444nfh.2007.07.01.04.19.01
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 01 Jul 2007 04:19:01 -0700 (PDT)
Message-ID: <46878DA3.103@gmail.com>
Date: Sun, 01 Jul 2007 13:18:59 +0200
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla Thunderbird 1.0.7 (Windows/20050923)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <511f47f50706260921o7c2b99c8nd277ce492da6c984@mail.gmail.com>	<87bqf2sk76.fsf@xs4all.nl>
	<a5a1faa10706270617i1b61e721ka05c587cdfe56fe7@mail.gmail.com>
In-Reply-To: <a5a1faa10706270617i1b61e721ka05c587cdfe56fe7@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GRUB 2 documentation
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
X-List-Received-Date: Sun, 01 Jul 2007 11:19:06 -0000

Khaled Hosny escribió:
> I'd like to work on this, any idea where to begin? should I start with
> grub legacy documentation and update/remove/add information to match
> that of grub2 or should I start from scratch?
> 

In my opinnion there are three ways to elaborate documentation.
1) From grub2 developer point of view.
2) From grub2 architecture.
3) From a grub2 user.


	As long as scripting is not well defined I think you can begin with the
grub2 architecture. I think knowing yourself the grub2 architecture can
make things easier when elaborating documentation from a grub2 user
point of view.

	I mean one of the first thing a grub2 documentation from a grub2 user
point of view should have is an introduction on how does grub2 work overall.

adrian15



