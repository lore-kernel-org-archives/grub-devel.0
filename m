Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnaG2-00084Q-TV
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 15:38:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36700)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VnaG0-00084K-Gh
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:38:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VnaFz-0003QH-C7
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:38:16 -0500
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:36967)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VnaFz-0003QA-5F
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:38:15 -0500
Received: by mail-wi0-f177.google.com with SMTP id cc10so5479186wib.4
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 12:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=me/rK1bTz/blWttNLcMgDNYSxFQjSKNn9D4RtdzypH0=;
	b=QGVQ69KEU+35/nPsDQOpJ2FApqTpo68pDT9k0yKQmYSC+5xnzQ73EB0O2ZKafPeQu6
	QJnsl+j6agDZVTqRP+zMMFgutI6sGgT+VxZdq/YZgHWmN/j1YrM+c06O0HXKaew4AqMz
	B49+Q4E13M7MO8pOdXA/C2tm+u8I4Ae4zJal1Kp+dBpgvXHVE1u275Gaxt+4G0KRMdZx
	z8Z+Jx22ewDXBhqb2DMhAzUKvFuoAH3qPI8kcfZGNJgHx6oKWWkT2B1KzJR7mod3Qdea
	8noVyp2O7Z4WJNjS5Mdroi4CbigB7uO0DODaDt/l7dWuVf0I8pKWJLkzw/e7DlmRqMwC
	KI6g==
MIME-Version: 1.0
X-Received: by 10.180.97.5 with SMTP id dw5mr19754236wib.42.1386016694211;
	Mon, 02 Dec 2013 12:38:14 -0800 (PST)
Received: by 10.216.219.133 with HTTP; Mon, 2 Dec 2013 12:38:14 -0800 (PST)
In-Reply-To: <CADtfRCVW1djg-y64f=cxRPOb156zAZwpWcp-zc=U8bt4+HJFWw@mail.gmail.com>
References: <1385423208-18212-1-git-send-email-jonmccune@google.com>
	<20131128213455.2aa3d691@opensuse.site>
	<CADtfRCVW1djg-y64f=cxRPOb156zAZwpWcp-zc=U8bt4+HJFWw@mail.gmail.com>
Date: Tue, 3 Dec 2013 00:38:14 +0400
Message-ID: <CAA91j0V1hSvDLtjNbvAxx1MOyVii1b0U7D6QJ05sBx2pDzu_YA@mail.gmail.com>
Subject: Re: [PATCH v0] Require human interaction to go to normal shell if
	grub.cfg has a problem
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Mon, 02 Dec 2013 20:38:17 -0000

On Tue, Dec 3, 2013 at 12:16 AM, Jonathan McCune <jonmccune@google.com> wro=
te:
> Replying here instead of the install_c thread to try to keep it clean.  I=
n
> response to:
>
> On Mon, Dec 2, 2013 at 11:18 AM, Andrey Borzenkov <arvidjaar@gmail.com>
> wrote:
>>
>> On Mon, Dec 2, 2013 at 11:09 PM, Jonathan McCune <jonmccune@google.com>
>> wrote:
>> > On Sat, Nov 9, 2013 at 4:51 AM, Vladimir '=F6-coder/phcoder' Serbinenk=
o
>> > <phcoder@gmail.com> wrote:
>> >>
>> >> Hello, all. install_c is feature complete and I intent to make it
>> >> upstream unless issues are raised until 16 Nov. It's available under
>> >> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c
>> >
>> >
>> > I just realized that the option --grub-mkimage is now accepted silentl=
y
>> > without having any effect in
>> > util/grub-install-common.c:grub_install_parse(). This makes it no long=
er
>> > feasible to easily wrap the mkimage command.  While most of the
>> > meaningful
>> > reasons to wrap grub-mkimage have now been added to grub-install, I've
>> > run
>> > into something I'm struggling to work around:  How do I add custom
>> > contents
>> > to a load.cfg, since util/grub-install.c seems to unconditionally
>> > grub_util_unlink(load_cfg)?
>> >
>>
>> Could you provide examples of your grub.cfg usage? I think we need to
>> have more real-life use cases to understand better how and when it is
>> used.
>
>
> The real life use case is a headless / unattended environment where it is
> better to reboot than to present a console prompt if there is some kind o=
f
> GRUB problem, since the machine will just sit there until somebody or
> something notices that it never booted up.
>

I still do not quite understand how rebooting can fix the problem. The
only case it may happen is when you have intermittent network issues
where grub fails to read some file.

I have a feeling that you attempt to paper over some problem outside of gru=
b.

