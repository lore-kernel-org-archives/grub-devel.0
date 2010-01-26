Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZplV-0000u0-Py
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2010 13:03:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZplT-0000oW-7w
	for grub-devel@gnu.org; Tue, 26 Jan 2010 13:03:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZplO-0000fY-Mg
	for grub-devel@gnu.org; Tue, 26 Jan 2010 13:03:46 -0500
Received: from [199.232.76.173] (port=45129 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZplO-0000fI-Gc
	for grub-devel@gnu.org; Tue, 26 Jan 2010 13:03:42 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:37398)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NZplN-0007eU-Qn
	for grub-devel@gnu.org; Tue, 26 Jan 2010 13:03:42 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	o0QI3dlD013031
	for <grub-devel@gnu.org>; Tue, 26 Jan 2010 10:03:39 -0800 (PST)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; CHARSET=US-ASCII; delsp=yes; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KWV00E007FSRF00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Tue,
	26 Jan 2010 10:03:39 -0800 (PST)
Received: from [192.168.253.2]
	(65-37-57-130.nrp4fair.roc.ny.frontiernet.net [65.37.57.130])
	by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009)) with ESMTPSA id <0KWV00HCK8TINMB0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Tue, 26 Jan 2010 10:03:21 -0800 (PST)
Date: Tue, 26 Jan 2010 13:03:17 -0500
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20100126170818.GA30854@thorin>
Sender: Seth.Goldberg@Sun.COM
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <B7CCE83A-09B9-44C7-AAB4-C44912D288EC@sun.com>
X-Mailer: iPhone Mail (7D11)
References: <20100126170818.GA30854@thorin>
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: PXE directory listing incorrectly reported as "success"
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
X-List-Received-Date: Tue, 26 Jan 2010 18:03:47 -0000


  How about returning one entry named 'pxe/tftp doesn't support  
directory listing' :).

   --S

On Jan 26, 2010, at 12:08 PM, Robert Millan <rmh@aybabtu.com> wrote:

>
> Hi,
>
> It appears that directory listing isn't supported by TFTP protocol (so
> says our wiki).
>
> Our pxe.c implements grub_pxefs_dir() as a dummy stub that returns
> GRUB_ERR_NONE.  This is obviously wrong, as it prevents the user from
> noticing that there was a problem, and silently reports an "empty"
> directory.  Instead, it should call grub_error ().
>
> Unfortunately, kern/fs.c relies on grub_pxefs_dir() returning
> GRUB_ERR_NONE in order to consider probing to be succesful.  If pxe
> returned an error, it wouldn't be considered a valid filesystem by
> the kernel.
>
> So I'm wondering, what would be a good solution to this?  We could add
> a proper probe() function and switch all filesystems to it, but only
> for the benefit of pxe it seems a bit overkill.
>
> Does someone have a better idea?
>
> -- 
> Robert Millan
>
>  "Be the change you want to see in the world" -- Gandhi
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


