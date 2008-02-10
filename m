Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOJ8y-0007fs-H1
	for mharc-grub-devel@gnu.org; Sun, 10 Feb 2008 15:51:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOJ8w-0007e1-6J
	for grub-devel@gnu.org; Sun, 10 Feb 2008 15:51:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOJ8v-0007d8-BI
	for grub-devel@gnu.org; Sun, 10 Feb 2008 15:51:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOJ8u-0007cb-Qv
	for grub-devel@gnu.org; Sun, 10 Feb 2008 15:51:16 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JOJ8u-0004Kd-Mu
	for grub-devel@gnu.org; Sun, 10 Feb 2008 15:51:16 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JOJ8k-0003gv-Et
	for grub-devel@gnu.org; Sun, 10 Feb 2008 21:51:08 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JOJ6i-0001Ka-BQ
	for grub-devel@gnu.org; Sun, 10 Feb 2008 21:49:00 +0100
Date: Sun, 10 Feb 2008 21:49:00 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080210204900.GB4916@thorin>
References: <20080210131656.GA4168@thorin> <200802102116.59159.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200802102116.59159.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] read --echo=[yes|no|wildcard]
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
X-List-Received-Date: Sun, 10 Feb 2008 20:51:18 -0000

On Sun, Feb 10, 2008 at 09:16:59PM +0100, Yoshinori K. Okuji wrote:
> On Sunday 10 February 2008 14:16, Robert Millan wrote:
> > Adds a parameter to define echoing behaviour in read.  Then one can use
> > --echo=no or --echo=wildcard to make it suitable for reading passwords.
> 
> Can you describe how you are planning to use it?

This doesn't work yet, because of the lexer bug I mentioned in the other thread,
but roughly:

menuentry "LOCK" {
  set menu_lock=1
}

menuentry "UNLOCK" {
  echo -n "Password: "
  read --echo=wildcard password
  if test $password=grubrocks ; then
    unset menu_lock
  fi
}

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


