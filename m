Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Csnw6-00067N-Bf
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 15:02:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Csnvr-00060u-R0
	for grub-devel@gnu.org; Sun, 23 Jan 2005 15:02:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Csnvj-0005yL-DP
	for grub-devel@gnu.org; Sun, 23 Jan 2005 15:01:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Csnvi-0005o9-S7
	for grub-devel@gnu.org; Sun, 23 Jan 2005 15:01:50 -0500
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsnQH-0006e2-EE
	for grub-devel@gnu.org; Sun, 23 Jan 2005 14:29:21 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CsnQH-0008RS-37
	for grub-devel@gnu.org; Sun, 23 Jan 2005 14:29:21 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <195A45C3-6D6A-11D9-A7B9-000A95A0560C@penguinppc.org>
References: <195A45C3-6D6A-11D9-A7B9-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <136D22C6-6D75-11D9-A7B9-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 23 Jan 2005 13:29:18 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79743a1bfc9ef524facff848009d40bcfc350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: debug prints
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
X-List-Received-Date: Sun, 23 Jan 2005 20:02:05 -0000

On Jan 23, 2005, at 12:10 PM, Hollis Blanchard wrote:
>
> Then grub_debug can be set at runtime to enable debugging messages, 
> which could be quite helpful. If we wanted to get fancy, we could turn 
> grub_debug into a set of flags (e.g. FILESYSTEM, PARTITION, DISK, 
> LINUX, MEMORY) to selectively debug specific systems.

Lots of good ideas. It sounds like the code should look like this:

enum grub_debug_area_t {
	GRUB_DEBUG_FILESYSTEM = 0x1,
	GRUB_DEBUG_PARTITION = 0x2,
	GRUB_DEBUG_DISK = 0x4,
	GRUB_DEBUG_LINUX = 0x8,
	GRUB_DEBUG_MEMORY = 0x10,
	...
};

#ifndef DEBUG
/* the compiler will optimize this function away */
grub_debug_printf (enum grub_debug_area_t area __unused__,
		const char *location __unused__,
		const char *fmt __unused__,
		...)
{
}
#else
grub_debug_printf (enum grub_debug_area_t area, const char *location, 
const char *fmt, ...)
{
	char *envflags = grub_env_get("debug");
	grub_uint32_t flags = strtoul(envflags);
	va_list ap;
	int ret;

	if (! (flags & area))
		return;

	va_start (ap, fmt);
	ret = grub_vprintf (fmt, ap);
	va_end (ap);
	return ret;
}
#endif

"area" it the bit specifying the type of debug message
"location" a string such as the module name (e.g. "ext2") or even file 
name if desired
"fmt ..." the printf debug string

(To enable all debug messages, you can "set debug -1".)

-Hollis



