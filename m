Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Csmye-0006Pc-ID
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 14:00:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Csmug-0005pD-S7
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:56:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsmuZ-0005ls-7W
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:56:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsmuX-0005cU-G7
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:56:33 -0500
Received: from [194.67.23.121] (helo=mx1.mail.ru)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsmPu-0001nP-TS
	for grub-devel@gnu.org; Sun, 23 Jan 2005 13:24:55 -0500
Received: from [83.76.38.191] (port=2241 helo=[192.168.1.100])
	by mx1.mail.ru with esmtp id 1CsmPu-000Jk5-00
	for grub-devel@gnu.org; Sun, 23 Jan 2005 21:24:54 +0300
Message-ID: <41F3EC0D.6060507@list.ru>
Date: Sun, 23 Jan 2005 19:25:17 +0100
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
X-List-Received-Date: Sun, 23 Jan 2005 19:00:47 -0000

P.S. You can do debug with bit mask like
#define DEBUG_COMMANDS 1
#define DEBUG_FILESYSTEM 2
#define DEBUG_OTHER 4
and then
int grub_debug_printf (int level,const char *fmt, ...)
{
    va_list ap;
    int ret;
    char*end;

    if (! grub_env_get("debug") || 
!(grub_strtoul(grub_env_get("debug"),&end,0)&level))
        return;
    grub_printf("Debug level %d:",level);
    va_start (ap, fmt);
    ret = grub_vprintf (fmt, ap);
    va_end (ap);
    return ret;
}



