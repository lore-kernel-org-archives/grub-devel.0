Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8X56-0002oW-Mn
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2009 05:39:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8X54-0002mY-PP
	for grub-devel@gnu.org; Thu, 12 Nov 2009 05:39:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8X50-0002iU-QP
	for grub-devel@gnu.org; Thu, 12 Nov 2009 05:39:10 -0500
Received: from [199.232.76.173] (port=56134 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8X50-0002i1-ED
	for grub-devel@gnu.org; Thu, 12 Nov 2009 05:39:06 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:46894 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N8X50-0003d5-06
	for grub-devel@gnu.org; Thu, 12 Nov 2009 05:39:06 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N8X4w-0000Dm-0O
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:39:03 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N8X4r-0007EE-09
	for grub-devel@gnu.org; Thu, 12 Nov 2009 11:38:57 +0100
Date: Thu, 12 Nov 2009 11:38:56 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091112103856.GA27359@thorin>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Roadmap for LUA support in GRUB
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
X-List-Received-Date: Thu, 12 Nov 2009 10:39:11 -0000

On Tue, Nov 10, 2009 at 07:38:01PM -0800, Roman Shaposhnik wrote:
> Hi!
> 
> I was very excited to see Ubuntu 9.10 being one of the first distributions to
> officially switch to GRUB v2, but there was one fly in that ointment
> of happiness -- the lack of Lua scripting :-(
> 
> Browsing the archives of grub-devel reveals that Lua support was moved to
> grub-extras which makes me ask these two questions:
>     1. Was the decision to move Lua based exclusively on the licensing concerns?

Hi,

Felix and Vladimir addressed some of the questions (size concerns, and the
risk to lose focus on our native scripting engine).  There are some things
I should clarify though:

First of all, there's no license problem.  We usually write our own code, but
when we have specific reasons to import it from another project, any license
that is compatible with GPL (v3 and later) would be considered suitable.

However, we only import code from external projects when there's an important
reason to do so.  For example, we imported LZMA code because we needed the
best compression around, and we didn't want to reinvent the wheel.  In the
specific case of LUA, this compromise didn't make sense to us since we already
had a scripting engine.

When we import external code, we don't ask that project to sign any paperwork
The GNU project considers it unpolite to make such requests to people who
didn't submit code to us in first place (this is documented in GCS).

The usual contributory agreement covers copyright assignment (so that FSF can
ensure code will always stay free), but MORE IMPORTANT than that is legal
assertion that the code you're submitting is your own.  The reason we do this
is so that we can assure users and distributors that GRUB is a legally safe
codebase, and that they won't be affected by claims of copyright infringement
if they implement it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


