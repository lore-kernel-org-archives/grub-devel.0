Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U7oVA-0006Qx-Mo
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2013 09:49:00 -0500
Received: from eggs.gnu.org ([208.118.235.92]:32793)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <horserivers@gmail.com>) id 1U7oV3-0006Op-Li
	for grub-devel@gnu.org; Tue, 19 Feb 2013 09:48:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <horserivers@gmail.com>) id 1U7oUs-0001P6-PO
	for grub-devel@gnu.org; Tue, 19 Feb 2013 09:48:53 -0500
Received: from mail-pb0-f49.google.com ([209.85.160.49]:38972)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <horserivers@gmail.com>) id 1U7oUs-0001Oi-Js
	for grub-devel@gnu.org; Tue, 19 Feb 2013 09:48:42 -0500
Received: by mail-pb0-f49.google.com with SMTP id xa12so2263101pbc.22
	for <grub-devel@gnu.org>; Tue, 19 Feb 2013 06:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:mime-version
	:content-type:content-disposition:user-agent;
	bh=k9j+JdJLeHeRrwkWhqh8IRVE2Eg+4T54l9PITSYrLk8=;
	b=nse+LB1eU4VJiHrfzbhe+2eifdsEKOPcBfuq0uN+HlOFp7J/MA/pOh0M0Qs7MqKUUw
	E8ERccm6ymf/1BN84oz9TaRr+t97lmCzt6MD1z2duwMSoGd/q6c0wD0/QbuzJ0DmOwmR
	QtFvcjsegFnQ+/hknS/Jb3Xo+bGR30Tr+oARNQRp4gsCAY9ghZh+gd80Nndv/3YTdU/t
	HIJ68w70vO9m+f/s/M4e4Ss86Vo9MbSWdHior0JJrpBim7bCCtf93ejHmG/dfgbcZTTS
	CY7NbdgvSR8Kruz7JFRy4Pa0y5PYtjLbXJ3xU9X7HfkkelUnv1tu1QcmatvjmImnkNvg
	7owQ==
X-Received: by 10.68.213.170 with SMTP id nt10mr41614728pbc.14.1361285321531; 
	Tue, 19 Feb 2013 06:48:41 -0800 (PST)
Received: from localhost ([118.186.128.246])
	by mx.google.com with ESMTPS id e6sm107670897paw.16.2013.02.19.06.48.33
	(version=TLSv1.1 cipher=RC4-SHA bits=128/128);
	Tue, 19 Feb 2013 06:48:40 -0800 (PST)
Date: Tue, 19 Feb 2013 13:04:16 +0800
From: horseriver <horserivers@gmail.com>
To: grub-devel@gnu.org
Subject: newbie question
Message-ID: <20130219050416.GE9573@debian.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.160.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Feb 2013 14:48:59 -0000

hi:)

  If booting from geub ,  how to know the address where the grub loads bootsect and setup  to ?
 thanks!

