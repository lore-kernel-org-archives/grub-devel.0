Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yhx5v-0005Y2-DY
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2015 05:25:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51900)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <derek.yuan@zoho.com>) id 1Yhx5s-0005Wj-Nz
	for grub-devel@gnu.org; Tue, 14 Apr 2015 05:25:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <derek.yuan@zoho.com>) id 1Yhx5p-00038U-Hz
	for grub-devel@gnu.org; Tue, 14 Apr 2015 05:25:20 -0400
Received: from sender1.zohomail.com ([74.201.84.155]:35977)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <derek.yuan@zoho.com>) id 1Yhx5p-000384-9D
	for grub-devel@gnu.org; Tue, 14 Apr 2015 05:25:17 -0400
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=zapps768; d=zoho.com; 
	h=date:from:to:message-id:subject:mime-version:content-type:user-agent; 
	b=RiEBRB1/cdmSXQKNIjcTnj81aE45uCzaJ3uVyjbUEMNfIYdFW+RzM7ia1e66/oLkRsS08fVBoxgw
	JlB5Yk+mCYSQVbNtnTQ/EM0tpZycd9PzEmtQxE8h9JIRxurjBZgS  
Received: from mail.zoho.com by mx.zohomail.com
	with SMTP id 1429003515114268.44282655282393;
	Tue, 14 Apr 2015 02:25:15 -0700 (PDT)
Date: Tue, 14 Apr 2015 17:25:15 +0800
From: derek yuan <derek.yuan@zoho.com>
To: <grub-devel@gnu.org>
Message-ID: <14cb730d712.f8ac2b86186308.8072696517472569126@zoho.com>
Subject: how to add a new platform support with GRUB2
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_252495_2124617163.1429003515069"
X-Priority: Normal
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 74.201.84.155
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
X-List-Received-Date: Tue, 14 Apr 2015 09:25:21 -0000

------=_Part_252495_2124617163.1429003515069
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

Hi, all:
    I want to add Loongson3A+RS780E platform to grub, what i have to do? where to begin?
    More information about this platform:
    CPU: loongson3A (mips64el)
    NorthBridge: RS780E
    SourthBridge: SB710

    Right now, grub supported loongson2F+cs5536 platform, loongson2F also the mips64el arch.

Thank you so much!
Best regards!

Derek



------=_Part_252495_2124617163.1429003515069
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: 7bit

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"><html><head><meta content="text/html;charset=UTF-8" http-equiv="Content-Type"></head><body ><div style='font-size:10pt;font-family:Verdana,Arial,Helvetica,sans-serif;'>Hi, all:<br>&nbsp;&nbsp;&nbsp; I want to add Loongson3A+RS780E platform to grub, what i have to do? where to begin?<br>&nbsp;&nbsp;&nbsp; More information about this platform:<br>&nbsp;&nbsp;&nbsp; CPU: loongson3A (mips64el)<br>&nbsp;&nbsp;&nbsp; NorthBridge: RS780E<br>&nbsp;&nbsp;&nbsp; SourthBridge: SB710<br><br>&nbsp;&nbsp;&nbsp; Right now, grub supported loongson2F+cs5536 platform, loongson2F also the mips64el arch.<br><br>Thank you so much!<br>Best regards!<br><br>Derek<br><br></div></body></html>
------=_Part_252495_2124617163.1429003515069--


