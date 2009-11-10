Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N809X-0007qt-MA
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 18:29:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N809U-0007nq-Gm
	for grub-devel@gnu.org; Tue, 10 Nov 2009 18:29:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N809P-0007jN-Mj
	for grub-devel@gnu.org; Tue, 10 Nov 2009 18:29:32 -0500
Received: from [199.232.76.173] (port=52097 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N809P-0007j8-Ga
	for grub-devel@gnu.org; Tue, 10 Nov 2009 18:29:27 -0500
Received: from web110304.mail.gq1.yahoo.com ([67.195.8.204]:21732)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <roger_r_cruz@yahoo.com>) id 1N809O-0002bE-OM
	for grub-devel@gnu.org; Tue, 10 Nov 2009 18:29:27 -0500
Received: (qmail 69764 invoked by uid 60001); 10 Nov 2009 23:29:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1257895765; bh=ZQKwzniXEoXjAaaQU/jvpcXnyRasA1DA7gSD6Rs69Ts=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=jg3ZSAHUBPomwueONs2g0hy7ZcU/+mBZEv4vs43dmfQZkKVSsFZVehtKpA+kI9k0xsImvwV98vfDAE6epFRHwFsFy1rjgvsk/VG431x7ycqcziboibtgWUMaTYTvXyZt2s1t5Luz5w/NPvG4WlyusWy586CRWZJGOnO648RWv6k=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=KnoSOK8iGoNr72JeAhbmIR3Ejd3MnVotAmJh9fT5nkavaFl6WQXRdDVW1qUcj6Ejjb89LSFFGZ5VWjadwnmgskWCrTDzZrxIOqSMJUplYdKba79l5ta0qR/FLuaoO3xgPUdnHEwzcJ6vFhFXE80LenP9PQyHekHJD2j+JDCxDrE=;
Message-ID: <845635.69741.qm@web110304.mail.gq1.yahoo.com>
X-YMail-OSG: PzWU.D4VM1lGPI5apNzb1RGru4GPLr1DuHfDMwsc5qvEaa3UuPoxvR4ViBbziKiqJQIZmg..RNcsjBXiFAZ1u.NwHvEbUDm3g8DZQ98CeYtNHkEEb.azJGHgnFqKdjwp8S.u0aC375GX9EDDQB4mNHRqfCug6J4xhdJXzHJGikX4aLbQi6qLa3dweTdm92GrzlKaG1IRDIyArxnLh6GJeb8XxFqrZ8Tuv0TqRCF9.afI9TdcEeuP.1u.NWkWv9iheOKzUtzxlxs5spYiaiJMOYFx2iC__eThgk7gwCFCi210NpnH298vkIYQBMB_S5LTLUdNlIYjGKlf1qHewlQD0a8QiIwz11UE.kI-
Received: from [75.150.106.249] by web110304.mail.gq1.yahoo.com via HTTP;
	Tue, 10 Nov 2009 15:29:25 PST
X-Mailer: YahooMailRC/211.6 YahooMailWebService/0.8.100.260964
Date: Tue, 10 Nov 2009 15:29:25 -0800 (PST)
From: Roger Cruz <roger_r_cruz@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-169110202-1257895765=:69741"
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: LVM write support from grub2. Writing to environment block in
	core.img
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Nov 2009 23:29:32 -0000

--0-169110202-1257895765=:69741
Content-Type: text/plain; charset=us-ascii

Hi there developers,

I posted this message last night and I was wondering if one of you would be kind enough to make a reply as to your assessment of having an LVM write function implemented.  I am in dire need to have this capability so I'm willing to code myself if need to.  I just need to understand the pitfalls and get an idea of the amount of time and work to implement it.  I have looked at the grub_lvm_read and it appears to have all the necessary logic to decode the lvm format.  I was thinking of reusing that code and at the end of it simply do a disk->dev->write which should invoke the underlying hard disk write routine (I'm new to grub2 so this is my understanding from a quick parse of the code).

Any help is extremely appreciate it... even if it is a short message to say my idea doesn't work because...

Thanks
R.

Date: Mon, 9 Nov 2009 17:11:53 -0800 (PST)
From: Roger Cruz <roger_r_cruz@yahoo.com>
Subject: LVM write support from grub2. Writing to environment block in
    core.img

I
have a system where the boot partition is on top of an LVM.  I'm using
the loadenv module to save state and remember the previously booted
entry.  I have something like this:

if [ ${prev_saved_entry} ];
then  saved_entry=${prev_saved_entry}  save_env saved_entry 
prev_saved_entry=  save_env prev_saved_entryfi
In examining why save_env is not writing to grubenv, I came across this LVM routine that says LVM writes are not supported.
static grub_err_t
grub_lvm_write (grub_disk_t disk __attribute ((unused)),
             grub_disk_addr_t sector __attribute ((unused)),
             grub_size_t size __attribute ((unused)),
            const char *buf __attribute ((unused)))
{
  return GRUB_ERR_NOT_IMPLEMENTED_YET;
}
Is
there a plan to add this support?  Anyone currently working on it that
I may get an early implementation from?  If not, is there a technical
reason why this would be hard for someone (maybe me) to implement?

As
a work-around, I'm considering using the environment block in
core.img.  Are there routines that can be run at boot time to allow
grub to change the variables there, perhaps using the same module
(loadenv) and so it can be used as "save_env -f core.img"?  Anyone see
any reasons why I shouldn't write to that space?

Thanks
Roger
--0-169110202-1257895765=:69741
Content-Type: text/html; charset=us-ascii

<html><head><style type="text/css"><!-- DIV {margin:0px;} --></style></head><body><div style="font-family:times new roman,new york,times,serif;font-size:12pt"><div>Hi there developers,<br><br>I posted this message last night and I was wondering if one of you would be kind enough to make a reply as to your assessment of having an LVM write function implemented.&nbsp; I am in dire need to have this capability so I'm willing to code myself if need to.&nbsp; I just need to understand the pitfalls and get an idea of the amount of time and work to implement it.&nbsp; I have looked at the grub_lvm_read and it appears to have all the necessary logic to decode the lvm format.&nbsp; I was thinking of reusing that code and at the end of it simply do a disk-&gt;dev-&gt;write which should invoke the underlying hard disk write routine (I'm new to grub2 so this is my understanding from a quick parse of the code).<br><br>Any help is extremely appreciate it... even if it
 is a short message to say my idea doesn't work because...<br><br>Thanks<br>R.<br><br>Date: Mon, 9 Nov 2009 17:11:53 -0800 (PST)<br>From: <span style="background: transparent none repeat scroll 0% 0%; cursor: pointer; -moz-background-clip: -moz-initial; -moz-background-origin: -moz-initial; -moz-background-inline-policy: -moz-initial;" class="yshortcuts" id="lw_1257817493_21">Roger Cruz</span> &lt;<a ymailto="mailto:roger_r_cruz@yahoo.com" href="mailto:roger_r_cruz@yahoo.com">roger_r_cruz@yahoo.com</a>&gt;<br>Subject: LVM write support from grub2. Writing to environment block in<br>&nbsp;&nbsp;&nbsp; core.img<br><br>I
have a system where the boot partition is on top of an LVM.&nbsp; I'm using
the loadenv module to save state and remember the previously booted
entry.&nbsp; I have something like this:<br><br>if [ ${prev_saved_entry} ];
then&nbsp; saved_entry=${prev_saved_entry}&nbsp; save_env saved_entry&nbsp;
prev_saved_entry=&nbsp; save_env prev_saved_entryfi<br>In examining why save_env is not writing to grubenv, I came across this LVM routine that says LVM writes are not supported.<br>static grub_err_t<br>grub_lvm_write (grub_disk_t disk __attribute ((unused)),<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_disk_addr_t sector __attribute ((unused)),<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_size_t size __attribute ((unused)),<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; const char *buf __attribute ((unused)))<br>{<br>&nbsp; return GRUB_ERR_NOT_IMPLEMENTED_YET;<br>}<br>Is
there a plan to add this support?&nbsp; Anyone currently working on it that
I may get an early implementation from?&nbsp; If not, is there a technical
reason why this would be hard for someone (maybe me) to implement?<br><br>As
a work-around, I'm considering using the environment block in
core.img.&nbsp; Are there routines that can be run at boot time to allow
grub to change the variables there, perhaps using the same module
(loadenv) and so it can be used as "save_env -f core.img"?&nbsp; Anyone see
any reasons why I shouldn't write to that space?<br><br>Thanks<br>Roger<br><br></div>
<!-- cg10.c4.mail.gq1.yahoo.com compressed/chunked Mon Nov  9 17:30:30 PST 2009 -->
</div></body></html>
--0-169110202-1257895765=:69741--


