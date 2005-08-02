Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DzwEl-0000lT-TC
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2005 08:51:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DzwEe-0000jE-Rm
	for grub-devel@gnu.org; Tue, 02 Aug 2005 08:51:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DzwEV-0000e6-3W
	for grub-devel@gnu.org; Tue, 02 Aug 2005 08:51:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DzwEU-0000Wi-Nd
	for grub-devel@gnu.org; Tue, 02 Aug 2005 08:50:58 -0400
Received: from [64.233.170.196] (helo=rproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DzwF7-0002Ap-F7
	for grub-devel@gnu.org; Tue, 02 Aug 2005 08:51:37 -0400
Received: by rproxy.gmail.com with SMTP id c16so1693197rne
	for <grub-devel@gnu.org>; Tue, 02 Aug 2005 05:38:52 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:disposition-notification-to:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=jy583LCsEkJxIyKifREPsfiOqR0OU/7RxrHT4stjrEI0SDH93to/awEy9/iIJzFsuKuaoCz0XRbhsbebt/3W/gf1msfA8N9sCeOUhRl5EeSmTRyblMd71v1L58qupsNYRUOHq8X5Viv2TKj4prbKrxfcm/1CfXYYrKtN82tDGEU=
Received: by 10.38.9.73 with SMTP id 73mr1417798rni;
	Tue, 02 Aug 2005 05:38:52 -0700 (PDT)
Received: from ?192.168.1.100? ([62.203.2.41])
	by mx.gmail.com with ESMTP id 59sm502940rnd.2005.08.02.05.38.51;
	Tue, 02 Aug 2005 05:38:52 -0700 (PDT)
Message-ID: <42EF6959.7060407@gmail.com>
Date: Tue, 02 Aug 2005 14:38:49 +0200
From: Vladimir Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla Thunderbird 1.0.2-1.3.2 (X11/20050324)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508012239.19691.okuji@enbug.org>
In-Reply-To: <200508012239.19691.okuji@enbug.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: grub-probefs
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
X-List-Received-Date: Tue, 02 Aug 2005 12:51:12 -0000

Yoshinori K. Okuji wrote:

>I have implemented grub-probefs which probes a filesystem module right now. If 
>you have a PC, please test it. Running it has no harm.
>
>Okuji
>
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu.org
>http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  
>
I tested it. As I understand the syntax is

./grub-probefs -m <device map> <GRUB file>

I have my GRUB floppy image mounted on ../../mnt (from current path)
I tried:

$ ./grub-probefs -m ./device.map \(fd0\)/boot/grub/core.img
grub-probefs: error: Cannot stat `(fd0)/boot/grub/core.img'

And also:

./grub-probefs -m ./device.map ../../mnt/boot/grub/core.img
cannot find a GRUB device for ../../mnt/boot/grub/core.img.

my device.map:

(fd0) /home/vova/grub/grub.img

my /etc/fstab:

....
/home/vova/grub/grub.img /home/vova/grub/mnt auto
umask=0,user,iocharset=utf8,noauto,exec,users,loop 0 0
....

                                                                        
                                          Vladimir



