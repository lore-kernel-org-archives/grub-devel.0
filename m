Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hy7pi-0005Dx-3B
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2007 10:58:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hy7pg-0005CP-Gx
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:58:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hy7pd-0005A8-Nv
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:58:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hy7pd-00059s-8v
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:58:53 -0400
Received: from wr-out-0506.google.com ([64.233.184.235])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1Hy7pc-0007cQ-RK
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:58:52 -0400
Received: by wr-out-0506.google.com with SMTP id 55so1280567wri
	for <grub-devel@gnu.org>; Tue, 12 Jun 2007 07:58:51 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=t9uvP2M4bG8YMYheXXtUPSMswVIvX4XAZEdI+8Fw8vGfShb3CQIRZKwyqCfHek9iG5/zfAaTkrE73i/0FGotrlt7dV3JQjkTJkglvhYW64rgtkQdN1JMD5w/Gf6t0/V2fK6FHiKZB32UWhNRXYitCldCfI7kGUyb8bUGHvLPma0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Tk9v9cn/kJtfOb8d7SNXOaM35aTmdW/QG0d+oaNSDjkt9QrtBrovqcbl/mv3JY5rMaDbAG5ZwLGkU5o1/GT23KT4OLPzG4wPnf784l8TBkGXYMYJRQq/otxXqvbA2AbTFsfQbLhOrzQFfIy2l/kJa80rxiNDwVQc6RDFBD4t7b0=
Received: by 10.78.201.10 with SMTP id y10mr2728659huf.1181660331255;
	Tue, 12 Jun 2007 07:58:51 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Tue, 12 Jun 2007 07:58:51 -0700 (PDT)
Message-ID: <8c0c43de0706120758p6d9147a4sdca8fc97da44eec1@mail.gmail.com>
Date: Tue, 12 Jun 2007 10:58:51 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Vim rules for editing GRUB 2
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
X-List-Received-Date: Tue, 12 Jun 2007 14:58:56 -0000

Does anyone have some vim rules for editing on GRUB 2?

I've noticed some files use both tabs and spaces for indentation, so
I'm not sure which to use to please everyone (or most people?)... Also
how many spaces should be used for indentation?

Thanks in advance!

-- 
Alex Roman <alex.roman@gmail.com>


