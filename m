Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsmUd-0007lM-IQ
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 13:29:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsmUM-0007eo-EC
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:29:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsmUC-0007Yq-3n
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:29:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsmUB-0007XJ-Kc
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:29:19 -0500
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsmCF-0000Yb-2O
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:10:47 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CsmCD-0003yS-PN
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:10:45 -0500
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <195A45C3-6D6A-11D9-A7B9-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 23 Jan 2005 12:10:44 -0600
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec790517bc123397324c2464fc507171d91c350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: debug prints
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
X-List-Received-Date: Sun, 23 Jan 2005 18:29:36 -0000

What would you guys think of something like this:

int grub_debug;
int grub_debug_printf (const char *fmt, ...)
{
	va_list ap;
	int ret;

	if (! grub_debug)
		return;
	va_start (ap, fmt);
	ret = grub_vprintf (fmt, ap);
	va_end (ap);
	return ret;
}

Then grub_debug can be set at runtime to enable debugging messages, 
which could be quite helpful. If we wanted to get fancy, we could turn 
grub_debug into a set of flags (e.g. FILESYSTEM, PARTITION, DISK, 
LINUX, MEMORY) to selectively debug specific systems.

-Hollis



