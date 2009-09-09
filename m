Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlNpa-00047A-OK
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2009 10:07:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlNpB-00041F-Og
	for grub-devel@gnu.org; Wed, 09 Sep 2009 10:07:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlNp1-0003z8-6X
	for grub-devel@gnu.org; Wed, 09 Sep 2009 10:07:05 -0400
Received: from [199.232.76.173] (port=34923 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlNp0-0003z0-Uj
	for grub-devel@gnu.org; Wed, 09 Sep 2009 10:06:55 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:51868)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MlNoz-0002mI-EJ
	for grub-devel@gnu.org; Wed, 09 Sep 2009 10:06:54 -0400
Received: from [85.180.42.84] (e180042084.adsl.alicedsl.de [85.180.42.84])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0MKuxg-1MlNow2yDX-000RRC; Wed, 09 Sep 2009 16:06:50 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1252504622.2998.14.camel@fz.local>
References: <1252504622.2998.14.camel@fz.local>
Content-Type: text/plain
Date: Wed, 09 Sep 2009 16:06:49 +0200
Message-Id: <1252505209.2998.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.91 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19WOjvupGLH8Cob0Fy6o5b/X72xiRyrnU7wFqJ
	BGDN75oV2iDI8sagnw7sHSYnD0iKpwd/LZ6FtZivpLvpG/KqUY
	hzqcoHLpaf4Vv/I9mAdIA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: install-sh and docs/mdate-sh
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
X-List-Received-Date: Wed, 09 Sep 2009 14:07:06 -0000

Am Mittwoch, den 09.09.2009, 15:57 +0200 schrieb Felix Zielcke:
> Is there any reason why we have install-sh and docs/mdate-sh?
> We don't use them anywhere and they're shipped with automake, which
> Okuji doestn't like anyway IIRC
> 

Oh I didn't notice configure even checks for install-sh.
But what about mdate-sh?

-- 
Felix Zielcke
Proud Debian Maintainer



