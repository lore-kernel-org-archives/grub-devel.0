Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4Rdr-0000TP-7M
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2004 16:34:59 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4Rdo-0000T4-UW
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:34:56 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4RdH-0000Jd-3e
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:34:54 -0500
Received: from [193.45.208.6] (helo=griffin.skarpodata.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1B4RdG-0000JD-GJ
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:34:22 -0500
Received: from bushwacker (h59n1c1o1044.bredband.skanova.com [81.225.48.59])
	by griffin.skarpodata.com (8.12.10/8.12.10) with SMTP id i2JLShHQ015469;
	Fri, 19 Mar 2004 22:28:43 +0100
Date: Fri, 19 Mar 2004 22:34:03 +0100
From: Johan Rydberg <jrydberg@night.trouble.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <20040319223403.412ac05c.jrydberg@night.trouble.net>
In-Reply-To: <405B64FB.4020109@ciam.ru>
References: <40595AA3.6000800@ciam.ru> <200403181331.51694.okuji@enbug.org>
	<405B64FB.4020109@ciam.ru>
X-Mailer: Sylpheed version 0.9.1 (GTK+ 1.2.10; i386-redhat-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Cc: 
Subject: Re: GRUB2: *BSD and more patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Mar 2004 21:34:57 -0000

Sergey Matveychuk <sem@ciam.ru> wrote:

: -  if (strncmp ("/dev/sd", path, 7) == 0 || strncmp ("/dev/hd", path, 7) == 0)
: +  if (strncmp ("/dev/sd", path, 7) == 0 || strncmp ("/dev/hd", path, 7) == 0 ||
: +      strncmp ("/dev/ad", path, 7) == 0 || strncmp ("/dev/wd", path, 7) == 0)

Doesn't the GCS say that lines should be broken before operators? Not
a biggie, but anway.

-- 
Johan Rydberg, Free Software Developer, Sweden
http://rtmk.sf.net | http://www.nongnu.org/guss/

Playing A Perfect Circle - Lullaby


