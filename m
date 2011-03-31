Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5IP2-0007mZ-KG
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 09:59:12 -0400
Received: from [140.186.70.92] (port=60380 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5IP0-0007mA-Bz
	for grub-devel@gnu.org; Thu, 31 Mar 2011 09:59:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q5IOz-0003tD-9h
	for grub-devel@gnu.org; Thu, 31 Mar 2011 09:59:10 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:38706)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>)
	id 1Q5IOw-0003s8-PY; Thu, 31 Mar 2011 09:59:06 -0400
Received: by qwa26 with SMTP id 26so1946860qwa.0
	for <multiple recipients>; Thu, 31 Mar 2011 06:59:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=NGxkpqI5PS4CMVGyMiDh4BksOUChqfM1v31zQNI5XV8=;
	b=nSUiZeKyvrzi6A47rh9ZCwIiRrjCB/CdXpSiwCnnpd3uMHCWzc3bUD6xX9afpDgvVS
	xVWfmi1tCHj9G7h/LFwko8Cfqeqbf8aTJX8wWBoohC6zY9v/IRbywv4aZUa50obwJWiw
	/wGm8WzDri5BRGFRQ8WbxC3pO2CJ5i3UaZ/ZU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=gtZ41kTx3GlZt/eFVm2IXB51MdrLXwheTtzPKadyfp8aJMLEg2u+yzd0fvdBYwSu0p
	UBh6UvFuSnMLb+RR3PDbvLGGLgYfTE4nt9YmDVZ4ThrNe+6TtUX9Qx9jCRC9oyVz7lLM
	HIv2PuTFoBRL90aL5hRBXyHDgLYf8CVmj67n4=
MIME-Version: 1.0
Received: by 10.229.32.194 with SMTP id e2mr2271639qcd.13.1301579945180; Thu,
	31 Mar 2011 06:59:05 -0700 (PDT)
Received: by 10.229.249.2 with HTTP; Thu, 31 Mar 2011 06:59:05 -0700 (PDT)
In-Reply-To: <20110331075151.GU9163@riva.ucam.org>
References: <20110330022536.GQ9163@riva.ucam.org>
	<F1.A0.29678.EB5D39D4@cdptpa-omtalb.mail.rr.com>
	<20110331075151.GU9163@riva.ucam.org>
Date: Thu, 31 Mar 2011 08:59:05 -0500
Message-ID: <AANLkTikgQLtHVwteOtybcXgBW4LruXRPdeG7PtfA1Nbc@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.41
Cc: Leslie Rhorer <lrhorer@satx.rr.com>, help-grub@gnu.org,
	Colin Watson <cjwatson@ubuntu.com>
Subject: Re: Full documentation for GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 Mar 2011 13:59:11 -0000

> I've wondered occasionally whether it would be worth it to include
> something like GRUB_STATIC in upstream grub-mkconfig; if set, this would
> cause grub-mkconfig to do nothing, perhaps printing a message. =C2=A0This
> would mean you wouldn't have to figure out how to disable distribution
> facilities that run grub-mkconfig for you; you could just set
> GRUB_STATIC=3D1 and write your own grub.cfg if you wanted. =C2=A0Vladimir=
, do
> you think you'd take such a change for 1.99?

Based on other messages in this thread, this likely wouldn't be very
effective.  Boot from a LiveCD?  It won't have GRUB_STATIC set.

IMO, a better option would be to control this from the config file
itself (and obviously it's already too late from one perspective,
there already exist distro releases with tools that won't respect it).

I would lean toward a solution wherein the tools refuse to modify a
config that contains any of

config_protected 1
config_protected yes
config_protected true

(and prints an appropriate message so a user who is trying to run a
boot fix-it tool is informed how to disable the protection, better
have a specific exit code as well so that wrapper tools which don't
show tool stdout/stderr to the user can detect this condition and
display their own message, possibly localized)

Then the tools can generate a config that starts with

# this file is auto-generated, allow re-generation (manual edits will be lo=
st)
config_protected false

Any user who opens the config in an editor should understand that a
change needs to be made to switch off auto-generation, they can most
likely infer the syntax they want or go read the documentation.


Ben

