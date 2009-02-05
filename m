Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVAgh-0000Wu-Gb
	for mharc-grub-devel@gnu.org; Thu, 05 Feb 2009 15:19:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVAgf-0000W4-W0
	for grub-devel@gnu.org; Thu, 05 Feb 2009 15:19:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVAge-0000Ud-Cj
	for grub-devel@gnu.org; Thu, 05 Feb 2009 15:19:01 -0500
Received: from [199.232.76.173] (port=41763 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVAge-0000UB-3H
	for grub-devel@gnu.org; Thu, 05 Feb 2009 15:19:00 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:59939
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LVAgd-00052S-LR
	for grub-devel@gnu.org; Thu, 05 Feb 2009 15:18:59 -0500
Received: from pinux (240.60.221.87.dynamic.jazztel.es [87.221.60.240])
	by mail.pina.cat (Postfix) with ESMTP id 7C304288F300B
	for <grub-devel@gnu.org>; Thu,  5 Feb 2009 21:18:56 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id F29A7759D; Thu,  5 Feb 2009 21:18:54 +0100 (CET)
Date: Thu, 5 Feb 2009 21:18:54 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090205201854.GA7629@pina.cat>
References: <4988F880.8090802@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4988F880.8090802@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Internationalization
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
X-List-Received-Date: Thu, 05 Feb 2009 20:19:02 -0000


Hello,

On Feb/04/2009, Varun Deshpande wrote:

> while going through todo list i came across Internationalization.
> http://grub.enbug.org/AboutInternationalization I would like to do
> translation or coding for indic languages. As i am  very new so can
> someone guide me for this.

Last month I did some work. For example:
http://lists.gnu.org/archive/html/grub-devel/2009-01/msg00118.html

You will see some threads and patches.

It's a full implementation of gettext, as example one string is
translating. Work to do: the compilation part (generate the .pot, .po,
generate the .mo, etc.). 

If you have knnowledge about autotools please, feel free (I can give
some help about "what has to do", but I have had no time to implement
and I'm not familiar on it).

Even, the scripts in Bash are translated (well, some strings, as
example, after comiting the infrastructure I will add the tranlsation to
other parts...)

Cheers,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


