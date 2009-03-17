Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ljcsp-0000l3-5n
	for mharc-grub-devel@gnu.org; Tue, 17 Mar 2009 13:15:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ljcsn-0000jG-08
	for grub-devel@gnu.org; Tue, 17 Mar 2009 13:15:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ljcsi-0000fd-1Y
	for grub-devel@gnu.org; Tue, 17 Mar 2009 13:15:16 -0400
Received: from [199.232.76.173] (port=59170 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ljcsh-0000fW-S3
	for grub-devel@gnu.org; Tue, 17 Mar 2009 13:15:11 -0400
Received: from mail-bw0-f167.google.com ([209.85.218.167]:48658)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Ljcsh-0003Nb-Ax
	for grub-devel@gnu.org; Tue, 17 Mar 2009 13:15:11 -0400
Received: by bwz11 with SMTP id 11so160328bwz.42
	for <grub-devel@gnu.org>; Tue, 17 Mar 2009 10:15:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=qJ1fjg3RChaqKy1U4MmtTQcDqI9zjT7tTXyjQGvcjls=;
	b=U9b1isLqJihsTr4Y/b4z4zwjLCqmymYVMrsq/BS48k7kAgJaJ1E3pRPLSe8AFUcea7
	nNNBZmZhkpNVqzW8DH8yHGop6DC+5tMpz+oDKcQ//5YNQjNl15qX7KQnC205DbeXSol+
	RaoQ+JKn3dStzHZRgRxV7e42T1pcUrYVDS0M0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=AnixuB2fspdXqU9MFrLEX8nAcFyPMfO7cqT3XXg/j/xdAE1il/LWrWFkE5vwiu9/cO
	d16PpsKWTKjXEH/MNI0Jqf1QYc0BOoaLfBKu0gvHA8Xdwm1SLkwCbJQVzEFAZMbekH3X
	qjSi2Ro7i/5JhsxUy3EjidOP2kVmpoHLjQvhg=
Received: by 10.103.226.20 with SMTP id d20mr125475mur.8.1237310109775;
	Tue, 17 Mar 2009 10:15:09 -0700 (PDT)
Received: from ?129.132.210.12? (vpn-global-dhcp3-012.ethz.ch [129.132.210.12])
	by mx.google.com with ESMTPS id j6sm13315524mue.4.2009.03.17.10.15.09
	(version=SSLv3 cipher=RC4-MD5); Tue, 17 Mar 2009 10:15:09 -0700 (PDT)
Message-ID: <49BFDA9D.7000304@gmail.com>
Date: Tue, 17 Mar 2009 18:15:09 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: liu Aleaxander <aleaxander@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
References: <b741c2440903171013t46e69f82rd8a592718842b4f2@mail.gmail.com>
In-Reply-To: <b741c2440903171013t46e69f82rd8a592718842b4f2@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: When will GSoC 2009 Ideas for GRUB be published?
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
X-List-Received-Date: Tue, 17 Mar 2009 17:15:17 -0000

As I said before don't see my pages as a reference. But probably the 
amount of work needed for both features together is still too small for 
GSoC. That's why it's in section "Probably not suitable for GSoC"
liu Aleaxander wrote:
> Thank you very much.
> 
> /*******
>  Scripts:
> 
>    - Finish scripting engine, loops, functions, pipes,... Scripting engine
>    is still incomplete
>    - Runtime autoconfig. It scans all the drives and creates a list of
>    detected OSes in grub2. Very useful for demonstrations and recovery.
> 
> *******/
> is that just one idea with two task or two ideas? I'm sorry to bother you
> for the simple or silly question, but as you can see, I'm very eager to
> participate in this year's GRUB-GSoC! So, I'll try every job I can try and I
> can do!
> 
> Thanks again!
> 


-- 

Regards
Vladimir 'phcoder' Serbinenko


