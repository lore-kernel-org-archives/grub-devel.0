Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkDbe-0008Fi-Hb
	for mharc-grub-devel@gnu.org; Sat, 23 Nov 2013 08:50:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkDbY-0008FW-Hj
	for grub-devel@gnu.org; Sat, 23 Nov 2013 08:50:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkDbT-00011M-B9
	for grub-devel@gnu.org; Sat, 23 Nov 2013 08:50:36 -0500
Received: from mail-qa0-x233.google.com ([2607:f8b0:400d:c00::233]:59141)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkDbT-00011I-3N
	for grub-devel@gnu.org; Sat, 23 Nov 2013 08:50:31 -0500
Received: by mail-qa0-f51.google.com with SMTP id o15so5742968qap.3
	for <grub-devel@gnu.org>; Sat, 23 Nov 2013 05:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=DiBrV0mFM3QQuP7xcYVU+JvKIuGMtaVwP73jdOYRt28=;
	b=P8GcSfvbj6iY+EJgoFhEWrlNDk2Fm8JNayLsLEJIIzbB13fTEFuMjufR514S2/T5GW
	SCj6p6Tsu2uj2DkNsqsevo61h0AmQaQqMDzN+gu85tFRJIGLFIaeQIVrJp/la1SpXc+J
	EL/LBh5jQ8d6+sj9PuKi9kJxV83J5X3VjnnT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=DiBrV0mFM3QQuP7xcYVU+JvKIuGMtaVwP73jdOYRt28=;
	b=a/SAM9RAxSLMxIhF0tCaPj1rhcG00PlEDXikx9F+QhNSiNY30YbBGg3r6suK6yHPBr
	Uz2SgI4gTkolm1dQrsuPknFWoPsiczeCoWexpW741NjTNTPjfl//FvIx8DslARXyF5vu
	N2sayQxZ90cZkBiNDESyaa1s9or4/5dBH03hfkQMqu6yUOZLYHqv5+SfgFJqqzJFqX2c
	4Os/4ZTdZ48rXXYrw4vHK22Vd+DbEvwIhiT/leliF0PhRNb+1ytit4ItpJgZM4o8TdtS
	aAo/La2Xq21YtN/FD2Ns6ruYJvXZzaI348GhS2poehF6M6XOV5vgOuWUWaMuSj7Mh7Uc
	4OEg==
X-Gm-Message-State: ALoCoQmXh5U4oB1+PN3P/K9fgy/OM5R9PcPb9UIeqPWECnS+rlA6XSUjCn/jTaEAx4UDw9ZVKxF1
MIME-Version: 1.0
X-Received: by 10.224.4.70 with SMTP id 6mr29760324qaq.86.1385214630399; Sat,
	23 Nov 2013 05:50:30 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Sat, 23 Nov 2013 05:50:30 -0800 (PST)
X-Originating-IP: [83.66.216.233]
In-Reply-To: <CAPSTskvHOU2PPfXgH3CE1_QNOfq4LZ6KS8sgeHX7DECwcOUjuA@mail.gmail.com>
References: <CAPSTsksnEsjLfhjzT1+mXhFmwc4DpiAEQq4eg6Aiyxevfdua_A@mail.gmail.com>
	<CAPSTskuZ2nHt6iKHfgFfWeBxpRyuqPmyXHd3AYCr1muaua+H7w@mail.gmail.com>
	<CAPSTskthox0_u0FUsMFZiazwf9MhBBFkgXmK031uOgf+hD6HVA@mail.gmail.com>
	<CAPSTsksdrJGFik68s-GrHPdPyCqo5xPPkn9HMOQPVa67S+-dMw@mail.gmail.com>
	<CAPSTskvHOU2PPfXgH3CE1_QNOfq4LZ6KS8sgeHX7DECwcOUjuA@mail.gmail.com>
Date: Sat, 23 Nov 2013 15:50:30 +0200
X-Google-Sender-Auth: QQGBAymYBOp64poy32A1-GWX5ao
Message-ID: <CAPSTskuxoL6H+41SYsmxiDh4srVF2Lj++yJd70mv6YoUpR+_pg@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 23 Nov 2013 13:50:41 -0000

More progress, but other problem. Compile passed through previous
error but breaks when building docs (which I really don't need).
Breaks at:

Making all in docs
gmake[2]: Entering directory `/asp/git/grub/docs'
Updating ./version.texi
restore=: && backupdir=".am$$" && \
am__cwd=`pwd` && CDPATH="${ZSH_VERSION+.}:" && cd . && \
rm -rf $backupdir && mkdir $backupdir && \
if (/usr/local/bin/makeinfo --version) >/dev/null 2>&1; then \
  for f in grub.info grub.info-[0-9] grub.info-[0-9][0-9] grub.i[0-9]
grub.i[0-9][0-9]; do \
    if test -f $f; then mv $f $backupdir; restore=mv; else :; fi; \
  done; \
else :; fi && \
cd "$am__cwd"; \
if /usr/local/bin/makeinfo   -I . \
 -o grub.info grub.texi; \
then \
  rc=0; \
  CDPATH="${ZSH_VERSION+.}:" && cd .; \
else \
  rc=$?; \
  CDPATH="${ZSH_VERSION+.}:" && cd . && \
  $restore $backupdir/* `echo "./grub.info" | sed 's|[^/]*$||'`; \
fi; \
rm -rf $backupdir; exit $rc
Bus error (core dumped)
Bus error (core dumped)
gmake[2]: *** [grub.info] Error 138
gmake[2]: Leaving directory `/asp/git/grub/docs'
gmake[1]: *** [all-recursive] Error 1

