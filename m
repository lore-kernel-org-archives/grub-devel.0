Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEaHJ-00066V-P4
	for mharc-grub-devel@gnu.org; Wed, 28 Aug 2013 03:34:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50306)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEaHD-000657-Ir
	for grub-devel@gnu.org; Wed, 28 Aug 2013 03:34:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEaH7-0001xA-7G
	for grub-devel@gnu.org; Wed, 28 Aug 2013 03:34:51 -0400
Received: from mail-wg0-f50.google.com ([74.125.82.50]:59847)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEaH7-0001x6-0G
	for grub-devel@gnu.org; Wed, 28 Aug 2013 03:34:45 -0400
Received: by mail-wg0-f50.google.com with SMTP id m15so5017739wgh.17
	for <grub-devel@gnu.org>; Wed, 28 Aug 2013 00:34:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type;
	bh=OBpSRcg3eQACnnys0Km68brXJTP96AV5th0JZDh7F8w=;
	b=vWlT9NIuR4k99hRuUe7W7TeM2ZtswItRchJSp/MWsQ0hOc7WZ7E7EOz8cEObOn94bu
	wtzj52WOAhfAt1Zjfi6dhJ7RcBXEwzdor4ugi2825cb7W5JV22e1el7lP1DP3PwS+LQY
	IIPXXeYSFy/A7uo4KofhLgXVUoa0ei2u1+NoAYgISienUbxJqxSEL3lOKA9gNHOZJ+/u
	7KUuvrdxrnbfddGRzm3s4VShEVOj9QwX1aDrQJrdMJgucs6OvQg5+bwkNQcWL6DegozQ
	OEYrNltw5rMy1KIyJvPp2zzNCBsgpX/V5I7Uss51kXZYngGMIvaYzvJJzwNg1aWQhjf6
	DUmA==
MIME-Version: 1.0
X-Received: by 10.180.84.97 with SMTP id x1mr916343wiy.4.1377675081946; Wed,
	28 Aug 2013 00:31:21 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.194.221.201 with HTTP; Wed, 28 Aug 2013 00:04:44 -0700 (PDT)
In-Reply-To: <20130329164335.6d89ab0a@opensuse.site>
References: <20130329164335.6d89ab0a@opensuse.site>
Date: Wed, 28 Aug 2013 15:04:44 +0800
X-Google-Sender-Auth: oMpvY7vAZG-K5s2VNnXQQAdq3Lg
Message-ID: <CAOx4COUZq=_7sXjJhf=NH5sezXYJ8gEiFuGuH1D5OtA2HqP_ig@mail.gmail.com>
Subject: Re: GRUB_CRYPTODISK_ENABLE undocumented
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.50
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
X-List-Received-Date: Wed, 28 Aug 2013 07:34:56 -0000

Hi Andrey,

2013/3/29 Andrey Borzenkov <arvidjaar@gmail.com>:
> Is it intentional? I hit it when testing grub on encrypted partition.
> When no, I'll submit a patch.

Do you have any progress on this? Besides document it, IMHO why not we
consider to remove it or make it default enable to receive more
testing from downstream ? Is there any consequence to enable it or
because it's not officially supported yet?

Even if it's immature, more testing is welcome to get all bugs sorted
and resolved.

Thanks,
Michael

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

