Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsEI1-0004WH-BR
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2005 00:58:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsEHr-0004RM-Be
	for grub-devel@gnu.org; Sat, 22 Jan 2005 00:58:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsEHg-0004Mp-IU
	for grub-devel@gnu.org; Sat, 22 Jan 2005 00:58:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsEHg-0004LR-Ec
	for grub-devel@gnu.org; Sat, 22 Jan 2005 00:58:08 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsDyR-0006gO-Ga
	for grub-devel@gnu.org; Sat, 22 Jan 2005 00:38:15 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CsDyQ-00072T-9S
	for grub-devel@gnu.org; Sat, 22 Jan 2005 00:38:14 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87acr2fscr.fsf@marco.marco-g.com>
References: <20050108234820.GA7198@miracle> <87acr2fscr.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <CD9263C3-6C37-11D9-9A0A-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 21 Jan 2005 23:38:11 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec790f21a992ef26ae7e4d1a14eb3f7ff531350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: strndup broken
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
X-List-Received-Date: Sat, 22 Jan 2005 05:58:22 -0000

On Jan 21, 2005, at 2:19 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> A while back I made the unpleasent discovery that grub_strndup was
>> broken. This patch fixes it, but the author has been having trouble
>> sending it out.
>
> Because of copyright problems (Ian did not assign his copyrights yet)
> and especially because the old function was just plain wrong I have
> rewritten it.
>
> Can you check if it works for you?  If I don't hear anything I will
> commit it next week or so.

This exposed a stupid bug I introduced months ago:

--- disk/powerpc/ieee1275/ofdisk.c      27 Dec 2004 13:46:20 -0000      
1.6
+++ disk/powerpc/ieee1275/ofdisk.c      22 Jan 2005 05:37:16 -0000
@@ -50,12 +50,12 @@ grub_ofdisk_open (const char *name, grub
  {
    grub_ieee1275_phandle_t dev;
    grub_ieee1275_ihandle_t dev_ihandle = 0;
-  char *devpath = 0;
+  char *devpath;
    /* XXX: This should be large enough for any possible case.  */
    char prop[64];
    int actual;

-  devpath = grub_strndup (name, grub_strlen (devpath) + 2);
+  devpath = grub_strndup (name, grub_strlen (name) + 2);
    if (! devpath)
      return grub_errno;

`devpath' is clearly NULL here.

I think it's in all our best interests to get a working strndup in 
soon. :)

-Hollis



