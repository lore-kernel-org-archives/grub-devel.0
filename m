Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbgjP-0001yM-RT
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 16:17:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbgjO-0001xM-8O
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:17:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbgjJ-0001ul-Ed
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:17:01 -0400
Received: from [199.232.76.173] (port=35234 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbgjJ-0001ue-84
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:16:57 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:61747)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MbgjI-0002HC-Pa
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:16:57 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n7DKGguO010296
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 13:16:54 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.02 64bit (built Apr 16
	2009))
	id <0KOB00900ZTBIZ00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Thu,
	13 Aug 2009 13:16:42 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.02
	64bit (built Apr 16 2009)) with ESMTPSA id
	<0KOC00F1F0B7KW20@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Thu, 13 Aug 2009 13:16:20 -0700 (PDT)
Date: Thu, 13 Aug 2009 13:14:40 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20090813200503.GC22130@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0908131314290.135434@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0908130904k5962ca12i75607a0b589ee6f9@mail.gmail.com>
	<20090813200503.GC22130@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH 2/2] Handle group offsets in UFS1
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
X-List-Received-Date: Thu, 13 Aug 2009 20:17:02 -0000

Hi,

   Yes, that's really the way it is :).

  --S

Quoting Robert Millan, who wrote the following on Thu, 13 Aug 2009:

> On Thu, Aug 13, 2009 at 06:04:35PM +0200, Vladimir 'phcoder' Serbinenko wrote:
>
> This looks a bit odd (a mask applied to an integer?), but if it's really
> this way, please go ahead with it.
>
> Btw, your mailer marked this attachment as application/octet-stream (I can't
> context-reply :-( )
>
> -- 
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


