Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JYPAK-0006Cg-8E
	for mharc-grub-devel@gnu.org; Sun, 09 Mar 2008 13:18:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JYPAH-00069C-5f
	for grub-devel@gnu.org; Sun, 09 Mar 2008 13:18:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JYPAF-00065u-5W
	for grub-devel@gnu.org; Sun, 09 Mar 2008 13:18:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JYPAE-00065i-UM
	for grub-devel@gnu.org; Sun, 09 Mar 2008 13:18:22 -0400
Received: from ti-out-0910.google.com ([209.85.142.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JYPAE-000560-4r
	for grub-devel@gnu.org; Sun, 09 Mar 2008 13:18:23 -0400
Received: by ti-out-0910.google.com with SMTP id a20so714942tia.10
	for <grub-devel@gnu.org>; Sun, 09 Mar 2008 10:18:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=9Pnu1rhlCGIQ4Vk7RtKIeE27yJ7v+d7nTkPrDol/dUc=;
	b=UuiDMHYuY8QZmR5iTG/GyPuLvtJ+/Idz0IbR2rXMzQl/0/6cEM2qN61Jt0kShRy+lbZw+nEGPq6CNChmVlO0g2EIkshfgZwj4MXs5nV2xhjQVGSTt79TLjbYeJs6BMVTP49nN6uRK/iL9JR4Nkij0mlxr2AaIIJgRKkJ5Bsu28E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=k4LZMT+GaGd6GBW2hPB5M3tqg2np+7NwiSt8T6jHK68PcQGy0Qs5edx+EgvFBzSe+eEw/FFIazblNNmDzlCFL32CMNrUvU02scbxNYrDwNbdchytcDaX+nNuH7kJdNpcsUTJ5ejkp+QyY4s0S7Qwxz1Vi3OHs++VaqL6vUxhmy4=
Received: by 10.110.53.11 with SMTP id b11mr830299tia.57.1205083099717;
	Sun, 09 Mar 2008 10:18:19 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Sun, 9 Mar 2008 10:18:19 -0700 (PDT)
Message-ID: <ca0f59980803091018y684de098l9ec5eef5313f74d6@mail.gmail.com>
Date: Mon, 10 Mar 2008 01:18:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87pru5rvo1.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200803070011.09384.okuji@enbug.org> <87bq5ptqss.fsf@xs4all.nl>
	<ca0f59980803080639t185b16bdo2d097c762cd68aae@mail.gmail.com>
	<87y78trz35.fsf@xs4all.nl>
	<ca0f59980803080856u3ea5846dqde5924855dff2391@mail.gmail.com>
	<87pru5rvo1.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: summer of code 2008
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
X-List-Received-Date: Sun, 09 Mar 2008 17:18:26 -0000

>  http://lists.gnu.org/archive/html/grub-devel/2006-10/msg00017.html

Thanks for the link. I've gone through all the posts in the thread, it
seems some important function is still not implemented, maybe i can
look into it when i have time.

btw, i have an idea about the iteration of grub objects. perhaps we
can add a new file system (proc), so that we can write the commands
like this:

for x in (proc)/modules/* ; do commands; done

Modules that export iterator can call a function like this:

register_procfs(name, func);

Also, about the local path, we can implement it using variable $pwd,
for example:

root=(hd0,0)
pwd=/boot/

then,

/aa -> (hd0,0)/aa
aa -> (hd0,0)/boot/aa

-- 
Bean


