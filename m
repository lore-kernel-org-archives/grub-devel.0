Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Csn02-0007La-Jd
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 14:02:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Csn01-0007LB-De
	for grub-devel@gnu.org; Sun, 23 Jan 2005 14:02:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Csn00-0007Ks-Ob
	for grub-devel@gnu.org; Sun, 23 Jan 2005 14:02:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Csmui-0005cU-Ls
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:56:44 -0500
Received: from [194.67.23.121] (helo=mx1.mail.ru)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsmM5-0001Zs-KK
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:20:57 -0500
Received: from [83.76.38.191] (port=2237 helo=[192.168.1.100])
	by mx1.mail.ru with esmtp id 1CsmM4-000IjY-00
	for grub-devel@gnu.org; Sun, 23 Jan 2005 21:20:56 +0300
Message-ID: <41F3EB1F.4000604@list.ru>
Date: Sun, 23 Jan 2005 19:21:19 +0100
From: Serbinenko Vladimir <serbinenko.vova@list.ru>
User-Agent: Mozilla Thunderbird 1.0 (X11/20041206)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <195A45C3-6D6A-11D9-A7B9-000A95A0560C@penguinppc.org>
In-Reply-To: <195A45C3-6D6A-11D9-A7B9-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam: Not detected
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
X-List-Received-Date: Sun, 23 Jan 2005 19:02:13 -0000

Hollis Blanchard wrote:

> What would you guys think of something like this:
>
> int grub_debug;
> int grub_debug_printf (const char *fmt, ...)
> {
>     va_list ap;
>     int ret;
>
>     if (! grub_debug)
>         return;
>     va_start (ap, fmt);
>     ret = grub_vprintf (fmt, ap);
>     va_end (ap);
>     return ret;
> }
>
> Then grub_debug can be set at runtime to enable debugging messages, 
> which could be quite helpful. If we wanted to get fancy, we could turn 
> grub_debug into a set of flags (e.g. FILESYSTEM, PARTITION, DISK, 
> LINUX, MEMORY) to selectively debug specific systems.
>
I would suggest that you use environment variable like
if(!grub_env_get("debug") || grub_strcmp(grub_env_get("debug"),"1"))
    return;


