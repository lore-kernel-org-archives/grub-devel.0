Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1My95W-0002RG-IZ
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2009 15:00:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1My95U-0002Qp-QY
	for grub-devel@gnu.org; Wed, 14 Oct 2009 15:00:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1My95Q-0002Pn-1g
	for grub-devel@gnu.org; Wed, 14 Oct 2009 15:00:40 -0400
Received: from [199.232.76.173] (port=58215 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1My95P-0002Ph-SF
	for grub-devel@gnu.org; Wed, 14 Oct 2009 15:00:35 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:54247)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1My95P-0007SJ-9p
	for grub-devel@gnu.org; Wed, 14 Oct 2009 15:00:35 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9EJ0VgW012465
	for <grub-devel@gnu.org>; Wed, 14 Oct 2009 12:00:31 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KRI00800PYEN900@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	14 Oct 2009 12:00:31 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KRI002DOQ4RL330@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 14 Oct 2009 12:00:27 -0700 (PDT)
Date: Wed, 14 Oct 2009 11:57:18 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4AD60064.5020807@mistur.org>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910141156010.10234@oretfbsg.Jrfg.Fha.PBZ>
References: <4AD60064.5020807@mistur.org>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: grub2pxe give a specific cfg file per host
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
X-List-Received-Date: Wed, 14 Oct 2009 19:00:41 -0000



Quoting Yoann Moulin, who wrote the following on Wed, 14 Oct 2009:

> Hi,
>
> I'm testing grub2pxe and I'd like to know if it's possible to give
> different configfile (diff that grub.cfg) per host/mac address such as
> pxelinux does with mac address detection.
> option-150 was used for that before but seem to not be implemented with
> grub2
>
> I'd like to do something like into the dhcpd.conf file:
>
> host test1 {
> hardware ethernet 00:1c:42:01:f8:18;
> fixed-address test1.local;
> filename "grub2pxe";
> option option-150 "/boot/grub/test1.cfg";
> }

   This is something that's absolutely essential to our customers.  It's 
something we rely on in Legacy GRUB and it's something that we'll need in 
GRUB2 when we make the transition.

  --S


