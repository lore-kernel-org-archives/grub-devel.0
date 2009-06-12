Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MFC53-0000xS-08
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2009 15:06:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MFC50-0000xL-Md
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:06:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MFC4u-0000x6-Ca
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:06:22 -0400
Received: from [199.232.76.173] (port=45570 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MFC4u-0000x3-90
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:06:16 -0400
Received: from web90302.mail.mud.yahoo.com ([216.252.100.139]:40706)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <sky_knight02@yahoo.com>) id 1MFC4r-00038n-Ct
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:06:15 -0400
Received: (qmail 21949 invoked by uid 60001); 12 Jun 2009 19:06:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1244833564; bh=71pf34k3HbO3eV98oIoICa89pXNrXT/Bm/KUmkDEZYY=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=6l4Wke+Xqz4tdKDk/wm1r+5NtMmrttUs26aXd0jtEICj0MytJ6diVpvTQh2+l3cYSxdsKjVCOg5q8te5+f0GO3OaZpysF0f9vuZXe7Zazk1kc3p3/fRJaSFYtiE8wN28Qzx1pGKLYd5J3fZGfM/nD/8BpF/DA+uYnhyk/sotiIY=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=r+4TLRlY3Bg0keTCnrdkQVVAol7z3PlW6Pgz+4KaAcN3+ldgT5AnqqD37C/6GriM50dgcwBYLatna+/V+x5PSdL0Fzt8p7YuWlpGTCOBdE9wBcus/tk4jvwjWO7Y/96e6AfMHx8wDoJq8ezUuzXy8MNMKIem88swPRIaAZ+o4LI=;
Message-ID: <242141.20796.qm@web90302.mail.mud.yahoo.com>
X-YMail-OSG: n9T8aE0VM1mMYO6OaKWnQvz4yZ3lqzI.EF.Iq7DM.3g82pr_ILu8Nep2XZefyoD_C6_6Ah87SqUhSFzILLdacpuz3Zx49RDvHVr_xDej1V96NBTvkP8.x003SczEW8ghsJqA0xv.SDyztdk4gZcYGjd.UJbrn0E6vby7gokf.ESq9CbiTcri7RL0JfCo2MyAM8A9G7XzgNzIlHf_ykmxE_6Y6jn2HPHcxE.4UlCvSK_4AeZBo35xXMHrVyOHybx3kmjVNWXcvaLRqlZv404-
Received: from [116.75.192.161] by web90302.mail.mud.yahoo.com via HTTP;
	Fri, 12 Jun 2009 12:06:03 PDT
X-Mailer: YahooMailClassic/5.4.12 YahooMailWebService/0.7.289.15
Date: Fri, 12 Jun 2009 12:06:03 -0700 (PDT)
From: sky knight <sky_knight02@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1718150609-1244833563=:20796"
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Require information in Grub-0.97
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
X-List-Received-Date: Fri, 12 Jun 2009 19:06:23 -0000


--0-1718150609-1244833563=:20796
Content-Type: text/plain; charset=us-ascii

Hi guys,

Can any one tell me what is the file name for displaying three lines before kernel loads.

The two lines out of three are 'kernel /vmliuz' & 'initrd /initrd' which is from the menu.lst and the third like is 'boot'.

I want to delete these lines as my work is to suppress outputs.


Thanks for your time.

Alagunambi Welkin.



      
--0-1718150609-1244833563=:20796
Content-Type: text/html; charset=us-ascii

<table cellspacing="0" cellpadding="0" border="0" ><tr><td valign="top" style="font: inherit;">Hi guys,<br><br>Can any one tell me what is the file name for displaying three lines before kernel loads.<br><br>The two lines out of three are 'kernel /vmliuz' &amp; 'initrd /initrd' which is from the menu.lst and the third like is 'boot'.<br><br>I want to delete these lines as my work is to suppress outputs.<br><br><br>Thanks for your time.<br><br>Alagunambi Welkin.<br></td></tr></table><br>



      
--0-1718150609-1244833563=:20796--


