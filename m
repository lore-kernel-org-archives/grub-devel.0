Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4L1P-0000BB-QO
	for mharc-grub-devel@gnu.org; Sun, 04 Mar 2012 18:39:23 -0500
Received: from eggs.gnu.org ([208.118.235.92]:60725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1S4L1N-0000Ax-2R
	for grub-devel@gnu.org; Sun, 04 Mar 2012 18:39:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1S4L1K-0002iJ-U9
	for grub-devel@gnu.org; Sun, 04 Mar 2012 18:39:20 -0500
Received: from mail-ee0-f41.google.com ([74.125.83.41]:65455)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <futur.andy@googlemail.com>) id 1S4L1K-0002go-Hd
	for grub-devel@gnu.org; Sun, 04 Mar 2012 18:39:18 -0500
Received: by eeke53 with SMTP id e53so1325520eek.0
	for <grub-devel@gnu.org>; Sun, 04 Mar 2012 15:39:16 -0800 (PST)
Received-SPF: pass (google.com: domain of futur.andy@googlemail.com designates
	10.14.100.207 as permitted sender) client-ip=10.14.100.207; 
Authentication-Results: mr.google.com; spf=pass (google.com: domain of
	futur.andy@googlemail.com designates 10.14.100.207 as permitted
	sender) smtp.mail=futur.andy@googlemail.com;
	dkim=pass header.i=futur.andy@googlemail.com
Received: from mr.google.com ([10.14.100.207])
	by 10.14.100.207 with SMTP id z55mr1534208eef.104.1330904356226
	(num_hops = 1); Sun, 04 Mar 2012 15:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=tfYb9PXAs/qLtDXeBVDo8GbPjkhUrg4vP32ntA1GsSw=;
	b=P+pbBwqdDJ+L0rczqS8c3uQiS0i+YhDkUFsAgfR/w6acUMWtk5bc1uviJrtwH1fCWW
	UrK/jtUBZ3X6xredZIEuLBYCPKooVvC0b0YjfrXvhadcUSadjNap3UFvZ+02rD18vF7U
	H/PrPkZYisOkUAzd9bkTEgYEzeRMb6vIXzVftxu3AvDsPEGf5/QcliWsxpU2bL0xKeZk
	vxo8smmQg2+4FFA9w8iKASod3SzpxJsTd1NmCkp3xuApA9y2JreYkRmyWJlJ+YZOzJ6O
	XLjJ4dO8JYFgo9CZuNw/aNAWdbDxvkAQPmaxttjy7GfBkUsJh3GRnKEDFSA0wGjZ739J
	WJzg==
Received: by 10.14.100.207 with SMTP id z55mr1128951eef.104.1330904356124;
	Sun, 04 Mar 2012 15:39:16 -0800 (PST)
Received: from [192.168.178.55] (p5091D536.dip.t-dialin.net. [80.145.213.54])
	by mx.google.com with ESMTPS id
	o11sm46015437eef.4.2012.03.04.15.39.13
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 04 Mar 2012 15:39:15 -0800 (PST)
Message-ID: <4F53FD20.7070205@googlemail.com>
Date: Mon, 05 Mar 2012 00:39:12 +0100
From: Andreas Born <futur.andy@googlemail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.2) Gecko/20120220 Thunderbird/10.0.2
MIME-Version: 1.0
To: Andreas Vogel <Andreas.Vogel@anvo-it.de>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Making exported variables really global
References: <4F536941.8070805@anvo-it.de> <4F536B8A.6060501@gmail.com>
	<4F537261.3070402@anvo-it.de> <4F5377CA.4020709@gmail.com>
	<4F539556.4070709@anvo-it.de> <4F53AC9D.7080108@anvo-it.de>
	<4F53D8B7.5010205@googlemail.com> <4F53F155.5010104@anvo-it.de>
In-Reply-To: <4F53F155.5010104@anvo-it.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Sun, 04 Mar 2012 23:39:22 -0000

Am 04.03.2012 23:48, schrieb Andreas Vogel:
> First of all thanks for your detailed comment.
>
> Am 04.03.2012 22:03, schrieb Andreas Born:
>> Am 04.03.2012 18:55, schrieb Andreas Vogel:
>>> Please let me summarize this issue after thinking about it again:
>>>
>>> Right now the submenu command opens a new context. All exported vars in
>>> the parent context are also exported to the new context of the submenu.
>>> This is the same behaviour like for Unix shells. The menuentry command
>>> doesn't open a new context, it runs in the context of the caller.
>>>
>>> For submenus there are 3 possibilities for how to behave:
>>>
>>> 1) Create a new context and run the submenu in the new context. After
>>> exiting the submenu, all variables in the submenu context are lost (this
>>> is the current behavior).
>> Personally, I like that solution best.
>> What's the problem? Currently there's no way and absolutely no way to
>> reliably get data from a submenu to a parent menu. This makes it
>> impossible to use submenus e.g. for settings menus.
>> By sharing the context this would not only be consistent with
>> menuentries but while significantly improving the situation it can't
>> cause any major harm. In case somebody relies on variables being
>> local, I'm pretty sure there's always a solution to achieve similar
>> behaviour by multiple variables. So making the context shared wouldn't
>> create any real troubles. But the way it is now - separate context for
>> submenu - does create problems. For example no settings menus and
>> there's no solution for that need at all! As in my opinion this is a
>> major applications for submenus something should be done about it.
> It seems you are missing the point here. Option 1) describes the
> situation like it is right now and means not to change the code and not
> being able to have submenus which are able to set variables in the
> callers context. As far as I understood Vladimirs first answer, there is
> already some kind of common understanding that this is something what
> should be changed in the future.
>
>>> 2) Don't create a new context and run the submenu in the same context as
>>> the caller. This would be the same behavior as for menuentry commands.
>>> This can be implemented by having a separate submenu command (e.g.
>>> submenu_source, or submenu_shared) or introducing a new submenu option
>>> (e.g. --shared 0| 1).
>> While I could live with such a solution, it seems just flawed to me.
>> Such a construct introduces unecessary complexity and inconsistency.
>> If there's such a switch for submenus why shouldn't there be one for
>> source, menuentry, ...?
>> As pointed out previously a separated context offers pretty much
>> nothing that's not possible with a shared one, so in most cases
>> --shared 1 would be fine. But having to write every time --shared 1
>> after a submenu or submenu_shared is quite cluttered. The use of such
>> constructs doesn't create the impression of a well designed language
>> for my part either.
> As far as I understood your comment, you're voting for option 2) but
> without needing to specify that the context should be shared with the
> calling context. In other words sharing the context should be enabled by
> default. Right?
Yes. Somehow missed that 1) wasn't about this. Sorry. Let's call it 4), 
which would be: no new context is created with submenus.
>
>>> 3) Create a new context for the submenu. On exit all exported
>>> environment variables in the submenu context are exported to the context
>>> of the caller. By this you have the advantage that all local
>>> (unexported) variables in the submenu context are really local, even for
>>> further submenu entries in the submenu, but all exported variables are
>>> global for the whole menu tree. Like for option 2) this can be achieved
>>> by establishing a new command or using an new option for the submenu
>>> command. But this behavior can also be the default behavior for submenus
>>> without the need to be able to enable/disable it.
>> I don't really like this one. It introduces a completely new and
>> complicated behaviour, which is not commonly found among other
>> software, especially not with bash.
>> I see the risk that even with very good documentation, this
>> implementation leads to unexpected results. And I think it could
>> happen that users won't be able to understand what's causing the
>> problems because shared and local variables are mixed. Such
>> unintuitive solutions should be avoided wherever possible and there
>> are two other possibilities which are in my view much better.
> The rule for this option is very simple and can be expressed in one
> sentence: "Regarding the menu system, all exported variables have a
> global scope."
Yes, but no matter where and how prominent you put it who reads this?
And not introducing the complexity of contexts with subshells, which 
offer little benefit here, makes it even easier.
> BTW, right now GRUB makes a difference between local (unexported) and
> global (exported) vars: global vars are "handed over" to the context of
> submenus, local vars not.
That's the same distinction subshells make so it's a common and 
well-known concept.
>   Options 3) just enhances this paradigm and
> treats global vars as read/write instead of readonly.
We actually then have three cases (there are 2 with 4) and even with 2) ):
  1) local variables: only visible in the current context
  2) exported/global variables: copied to new contexts
  3) really global variables: copied back and forth between contexts
This is unnecessarily complicated and using 3) only with a special 
command like submenu doesn't make the distinction easier to grasp.
In my view this is even easier:
"In the menu system there is one shared context."
And this behaves like menuentries.
> The comparison with bash is senseless - we are talking about a menu
> system and not about subshells in general.
Bash and it's concepts are well known. On the other hand introducing 
new, not commonly used concepts makes it unnecessarily hard to use and 
understand the grub shell. Why make it complicated if you can keep it 
simple?

Andreas

