Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VJG75-000146-6r
	for mharc-grub-devel@gnu.org; Tue, 10 Sep 2013 01:03:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33733)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VJG6v-00013X-JU
	for grub-devel@gnu.org; Tue, 10 Sep 2013 01:03:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VJG6o-0007fx-7T
	for grub-devel@gnu.org; Tue, 10 Sep 2013 01:03:33 -0400
Received: from mail-ob0-f176.google.com ([209.85.214.176]:39036)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1VJG6o-0007fr-2p
	for grub-devel@gnu.org; Tue, 10 Sep 2013 01:03:26 -0400
Received: by mail-ob0-f176.google.com with SMTP id uz19so6695655obc.21
	for <grub-devel@gnu.org>; Mon, 09 Sep 2013 22:03:25 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=LMiXvW0ncrSZbtLG1cH0C4foEhW4AEKQfVpbydDB8Yo=;
	b=N8uZehBP/cz0e+GbuEpAK94w4bW9c7x+yCtEI8mlW9NDUaULSBxgOTak+AyIz9b1es
	vFV2Yfz+WgKQfcMNjEWyY9KJfGVXC+bzjb1NwbvUkTslBVHO7mWFnoNegEtCj/7qTj+v
	qiv8zAU/Y/4yEkvgSrbdHIfXx9g4GprvnxuHuGYjOeqzJk1YDApeHO8yQlZMzSJ/ebeP
	KaeatQkQHoGyThJSWg8IyTcbKrWMJCXBfUqeOOi+cnNLe+rbN9PKRaNZuYaAU5UWfGV3
	USK9y0i/+CaihoorDK7V+CXW7T+u7KFmJGr9enoZ6NWCBbiWX1q947rvQ+/j2b6SVQ6+
	5YdQ==
X-Gm-Message-State: ALoCoQltWbsHK4I2S/SC+GI7rNHYpZqxvKEN2yZX8RgTLka918WlW4sq988te59U6ZbkavIVp5dL
X-Received: by 10.60.51.196 with SMTP id m4mr13994946oeo.1.1378789405022;
	Mon, 09 Sep 2013 22:03:25 -0700 (PDT)
Received: from crass-Ideapad-Z570 (cpe-70-113-30-216.austin.res.rr.com.
	[70.113.30.216])
	by mx.google.com with ESMTPSA id rl1sm18111296oeb.7.1969.12.31.16.00.00
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 09 Sep 2013 22:03:24 -0700 (PDT)
Date: Tue, 10 Sep 2013 00:03:12 -0500
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Beware using modules from different grub versions (was error:
	cannot allocate real mode pages)
Message-ID: <20130910000312.2f2fef4c@crass-Ideapad-Z570>
In-Reply-To: <20130910065918.0c2cb911@opensuse.site>
References: <20130909212731.3c4ab26b@crass-Ideapad-Z570>
	<20130910065918.0c2cb911@opensuse.site>
X-Mailer: Claws Mail 3.9.1 (GTK+ 2.24.17; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.176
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
X-List-Received-Date: Tue, 10 Sep 2013 05:03:41 -0000

On Tue, 10 Sep 2013 06:59:18 +0400
Andrey Borzenkov <arvidjaar@gmail.com> wrote:

> > Regardless, there's another issue, the difficulty in ensuring where
> > modules are being loaded from.  Currently, modules are searched for
> > in the $prefix directory.  But $prefix is used for many other
> > things as well, like config loading and font loading.  So if you
> > want the fonts coming from the ubuntu install, but the modules
> > coming from a newer grub, you have problems.
> >   
> 
> grub is using whatever font is loaded using loadfont command. So just
> load it from your preferred location.

This may not be known until runtime or may not be desirable to
hard-code it into the config.  If you want to load a particular OS's
grub install, you might like to load its interface as if you had booted
from that grub install directly.  So let it load whatever font it
wants.  You shouldn't need to care about it.  This generally works now
by making sure the $prefix is correctly set before a "configfile"
command.

> > I see two potential, non-mutually exclusive solutions.   
> 
> I'm afraid I miss the problem.

The problem, as stated above, is that $prefix is used as a base
location for many types of grub files (fonts, modules, configs,
locales, etc..).  It may not be desirable to load all these from the
same prefix.  As I found out after banging my head against a wall for a
couple of days trying to figure out why grub was failing to load my
ubuntu install with the "error: cannot allocate real mode pages".  I
don't want the grub modules to load from the older ubuntu grub install,
however I do want $prefix to point to the ubuntu grub install location
so that locales, fonts, configs, etc.. are properly located.

I'm using multi-purpose USB stick (boot several different machines and
isos), which is installed with the repo HEAD to boot my ubuntu server
which has a non-bootable (inside an encrypted container) ubuntu
install, which has an older version of grub installed.

Does that help to clarify?

