Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FgsLL-0005K0-Ic
	for mharc-grub-devel@gnu.org; Thu, 18 May 2006 19:55:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FgsLJ-0005JP-Op
	for grub-devel@gnu.org; Thu, 18 May 2006 19:55:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FgsLH-0005JD-Bp
	for grub-devel@gnu.org; Thu, 18 May 2006 19:55:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FgsLH-0005JA-55
	for grub-devel@gnu.org; Thu, 18 May 2006 19:55:43 -0400
Received: from [64.233.184.233] (helo=wr-out-0506.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FgsOT-0008Gy-4M
	for grub-devel@gnu.org; Thu, 18 May 2006 19:59:01 -0400
Received: by wr-out-0506.google.com with SMTP id 68so761165wra
	for <grub-devel@gnu.org>; Thu, 18 May 2006 16:55:42 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=FbQPTpZnVLPeOOYCxSwjVXJqJp4ubUqusCEIoVF0dCIFpyd4YVtNk+VPIlvZG67E6Vv280rTkXPRQcLlNK5uds0pR/DCwMfeUvOC7oVaLEYubCMEJJGnuXsspENXVJRI+hDFxwg1NibltfEu8RyDYi2fHMyKdpUoEhjg4BNMzxo=
Received: by 10.64.185.17 with SMTP id i17mr727497qbf;
	Thu, 18 May 2006 16:55:42 -0700 (PDT)
Received: by 10.64.48.2 with HTTP; Thu, 18 May 2006 16:55:42 -0700 (PDT)
Message-ID: <5876e7e80605181655i13120caake5dfcdd0542e9f52@mail.gmail.com>
Date: Thu, 18 May 2006 18:55:42 -0500
From: "=?ISO-8859-1?Q?Jes=FAs_Velazquez?=" <jesus.velazquez@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_47626_14299474.1147996542410"
Subject: Question regarding Grub2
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
X-List-Received-Date: Thu, 18 May 2006 23:55:46 -0000

------=_Part_47626_14299474.1147996542410
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi guys:

In a SMP machine, is it possible to execute code on another CPU other that
the boot cpu?. How can it be accomplished?

I'm doing some machine check testing and I created a module to read MSR, its
work fine but I have to setup some machine checks registers on all cpus.
But, As far as I concerned, the OS starts up the cpus on a SMP machine. How
can It be possible in Grub2?


Thanks.

Jesus

------=_Part_47626_14299474.1147996542410
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi guys:<br><br>In a SMP machine, is it possible to execute code on another CPU other that the boot cpu?. How can it be accomplished?<br><br>I'm
doing some machine check testing and I created a module to read MSR, its
work fine but I have to setup some machine checks registers on all cpus. But, As far as I concerned, the OS starts up the cpus on a SMP machine. How can It be possible in Grub2?<br><br><br>Thanks.<br><br>Jesus<br clear="all">
<br>

------=_Part_47626_14299474.1147996542410--


