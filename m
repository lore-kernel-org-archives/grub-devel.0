Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VKVVn-0005k7-CM
	for mharc-grub-devel@gnu.org; Fri, 13 Sep 2013 11:42:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VKPWj-0008Ac-Qs
	for grub-devel@gnu.org; Fri, 13 Sep 2013 05:19:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VKPWe-0001ec-Sh
	for grub-devel@gnu.org; Fri, 13 Sep 2013 05:18:57 -0400
Received: from mail-ee0-f50.google.com ([74.125.83.50]:59074)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VKPWe-0001eJ-JH
	for grub-devel@gnu.org; Fri, 13 Sep 2013 05:18:52 -0400
Received: by mail-ee0-f50.google.com with SMTP id d51so444031eek.9
	for <grub-devel@gnu.org>; Fri, 13 Sep 2013 02:18:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=Yf1DUyIpsKmQMsltAe1rAZj11EXLz8Jbu3ksNxgSuMo=;
	b=U1Zj0TWZv357Iv3xkjWX5N7ecpNyk+C55Ri/AyWNkYP2mdrc3rIJ7Wi3wRtBtVoUd1
	Ey2MUd5lwhupXD57eeuC7T9sIzb7BkhFvQ0G9rurh2Hy298YcvOeUJo28/RqrhbUBIdi
	9jLOj7191kT5VlRMorqQa95hcwJ5v8EO5980Q8oWR5VFO2g1Hzh4owSa5KZxuaCNup9n
	KgvJ2L/CcM032+zQmB22wtYqpm56FMEU8iaFGjQo5oGJcsrY8+CczSpbO6qR7rebPe4r
	EjGswsVpBx4t3yf1wwm/lWJHgBSaf2bRbcGaEelnoQe/jDwLI2dhcxdHytG+AcpGo2QA
	ioKg==
X-Gm-Message-State: ALoCoQlE5a6G5DAPHZiqRtlkQMN9K3PYWUciDrLJATvUNo+2RpeyDVihVpG0Bg4gduyy7eD00ikA
MIME-Version: 1.0
X-Received: by 10.15.77.199 with SMTP id p47mr2519784eey.50.1379063931195;
	Fri, 13 Sep 2013 02:18:51 -0700 (PDT)
Received: by 10.223.172.200 with HTTP; Fri, 13 Sep 2013 02:18:51 -0700 (PDT)
In-Reply-To: <20130911133129.GB10979@riva.ucam.org>
References: <20130911131804.GA10979@riva.ucam.org>
	<20130911133129.GB10979@riva.ucam.org>
Date: Fri, 13 Sep 2013 17:18:51 +0800
Message-ID: <CACtxs8r+hzwrBS9Oe8a7V+J83sroz3KhX7A9D_NZ30HsUP7cWA@mail.gmail.com>
Subject: Re: [RFC][PATCH] Allow hotkeys to interrupt hidden menu
From: Franz Hsieh <franz.hsieh@canonical.com>
To: Colin Watson <cjwatson@ubuntu.com>
Content-Type: multipart/alternative; boundary=001a11c34a12be0e0f04e6405703
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.50
X-Mailman-Approved-At: Fri, 13 Sep 2013 11:42:21 -0400
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Fri, 13 Sep 2013 09:19:02 -0000

--001a11c34a12be0e0f04e6405703
Content-Type: text/plain; charset=ISO-8859-1

On Wed, Sep 11, 2013 at 9:31 PM, Colin Watson <cjwatson@ubuntu.com> wrote:

> Hi Franz,
>
> Throughout this patch, please take care to adhere to the GRUB coding
> style.  This is definitely an improvement over previous versions I've
> reviewed, but it still has a number of places where functions are called
> or declared with no space before the opening parenthesis.  That is,
> "function()" should become "function ()".  I know it's a minor point,
> but it makes code much easier to read when it's all in the same style.
>
> On Wed, Sep 11, 2013 at 02:18:04PM +0100, Franz Hsieh (via Colin Watson)
> wrote:
> > +static struct
> > +{
> > +  char *name;
> > +  int key;
> > +} function_key_aliases[] =
> > +  {
> > +    {"f1", GRUB_TERM_KEY_F1},
> > +    {"f2", GRUB_TERM_KEY_F2},
> > +    {"f3", GRUB_TERM_KEY_F3},
> > +    {"f4", GRUB_TERM_KEY_F4},
> > +    {"f5", GRUB_TERM_KEY_F5},
> > +    {"f6", GRUB_TERM_KEY_F6},
> > +    {"f7", GRUB_TERM_KEY_F7},
> > +    {"f8", GRUB_TERM_KEY_F8},
> > +    {"f9", GRUB_TERM_KEY_F9},
> > +    {"f10", GRUB_TERM_KEY_F10},
> > +    {"f11", GRUB_TERM_KEY_F11},
> > +    {"f12", GRUB_TERM_KEY_F12},
> > +  };
> > +
>
> This is essentially a copy of hotkey_aliases from
> grub-core/commands/menuentry.c, and there's duplicated lookup code as
> well.  Can you find any way to share it?  Since we certainly don't want
> to put this in the kernel, and neither the sleep module nor the normal
> module really ought to depend on the other, I suspect that doing so
> would require a new module for shared menu code, which may well be
> overkill for this, but it's worth a look.
>

I also agree to remove duplicate code, but seems not easy to do it unless
we have a shared module, right? Well it would take me some time to evaluate.

At the very least it would be a good idea to bring the contents of this
> structure into sync with hotkey_aliases and add comments to encourage
> developers to keep them that way.
>
> I think we should also call this kind of thing simply "hotkey"
> consistently across the code, rather than it sometimes being
> "function_key" or "fnkey".
>


>
> > +      if (key == fnkey)
> > +     {
> > +       char hotkey[32] = {0};
> > +       grub_snprintf(hotkey, 32, "%d", key);
> > +       grub_env_set("hotkey", (char*)&hotkey);
> > +       return 1;
> > +     }
>
> We've generally tried to get rid of this kind of static allocation.  Use
> grub_xasprintf instead:
>
>   if (key == fnkey)
>     {
>       char *hotkey = grub_xasprintf ("%d", key);
>       grub_env_set ("hotkey", hotkey);
>       grub_free (hotkey);
>       return 1;
>     }
>
> > +int
> > +grub_menu_get_hotkey (void)
>
> This function is only used in this file, so it should be static.
>

These idea are good and I will do these changes in my patch.

Rather than having to configure this explicitly, I have an alternative
> suggestion, which ties into my earlier suggestion of making the hotkey
> code a bit more shared.  Why not have sleep --interruptible look up the
> hotkeys configured in the menu and automatically honour any of those?
> That way you wouldn't have to configure hotkeys in two places (grub.cfg
> and /etc/default/grub).  Plus, I'm always more comfortable with patches
> that don't require adding configuration options.
>

Agree with Colin's points and I will update the patch.
By the way I would like to combine --function-key and --interruptible. I
think
it is a simple way that sleep.mod always checks ESC for interrupt and
f1~f12 for the
hotkey.

Thanks for your reviews and if there is any good suggestion, please feel
free to tell me.

Regards,
Franz Hsieh

--001a11c34a12be0e0f04e6405703
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><div class=3D"gmail_extra"><br><br><div class=3D"gmail=
_quote">On Wed, Sep 11, 2013 at 9:31 PM, Colin Watson <span dir=3D"ltr">&lt=
;<a href=3D"mailto:cjwatson@ubuntu.com" target=3D"_blank">cjwatson@ubuntu.c=
om</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">Hi Franz,<br>
<br>
Throughout this patch, please take care to adhere to the GRUB coding<br>
style. =A0This is definitely an improvement over previous versions I&#39;ve=
<br>
reviewed, but it still has a number of places where functions are called<br=
>
or declared with no space before the opening parenthesis. =A0That is,<br>
&quot;function()&quot; should become &quot;function ()&quot;. =A0I know it&=
#39;s a minor point,<br>
but it makes code much easier to read when it&#39;s all in the same style.<=
br>
<br>
On Wed, Sep 11, 2013 at 02:18:04PM +0100, Franz Hsieh (via Colin Watson)<br=
>
wrote:<br>
<div class=3D"im">&gt; +static struct<br>
&gt; +{<br>
&gt; + =A0char *name;<br>
&gt; + =A0int key;<br>
&gt; +} function_key_aliases[] =3D<br>
&gt; + =A0{<br>
&gt; + =A0 =A0{&quot;f1&quot;, GRUB_TERM_KEY_F1},<br>
&gt; + =A0 =A0{&quot;f2&quot;, GRUB_TERM_KEY_F2},<br>
&gt; + =A0 =A0{&quot;f3&quot;, GRUB_TERM_KEY_F3},<br>
&gt; + =A0 =A0{&quot;f4&quot;, GRUB_TERM_KEY_F4},<br>
&gt; + =A0 =A0{&quot;f5&quot;, GRUB_TERM_KEY_F5},<br>
&gt; + =A0 =A0{&quot;f6&quot;, GRUB_TERM_KEY_F6},<br>
&gt; + =A0 =A0{&quot;f7&quot;, GRUB_TERM_KEY_F7},<br>
&gt; + =A0 =A0{&quot;f8&quot;, GRUB_TERM_KEY_F8},<br>
&gt; + =A0 =A0{&quot;f9&quot;, GRUB_TERM_KEY_F9},<br>
&gt; + =A0 =A0{&quot;f10&quot;, GRUB_TERM_KEY_F10},<br>
&gt; + =A0 =A0{&quot;f11&quot;, GRUB_TERM_KEY_F11},<br>
&gt; + =A0 =A0{&quot;f12&quot;, GRUB_TERM_KEY_F12},<br>
&gt; + =A0};<br>
&gt; +<br>
<br>
</div>This is essentially a copy of hotkey_aliases from<br>
grub-core/commands/menuentry.c, and there&#39;s duplicated lookup code as<b=
r>
well. =A0Can you find any way to share it? =A0Since we certainly don&#39;t =
want<br>
to put this in the kernel, and neither the sleep module nor the normal<br>
module really ought to depend on the other, I suspect that doing so<br>
would require a new module for shared menu code, which may well be<br>
overkill for this, but it&#39;s worth a look.<br></blockquote><div><br></di=
v><div>I also agree to remove duplicate code, but seems not easy to do it u=
nless<br>we have a shared module, right? Well it would take me some time to=
 evaluate.<br>
 <br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.=
8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
At the very least it would be a good idea to bring the contents of this<br>
structure into sync with hotkey_aliases and add comments to encourage<br>
developers to keep them that way.<br>
<br>
I think we should also call this kind of thing simply &quot;hotkey&quot;<br=
>
consistently across the code, rather than it sometimes being<br>
&quot;function_key&quot; or &quot;fnkey&quot;.<br></blockquote><div>=A0</di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;borde=
r-left:1px solid rgb(204,204,204);padding-left:1ex">
<div class=3D"im"><br>
&gt; + =A0 =A0 =A0if (key =3D=3D fnkey)<br>
&gt; + =A0 =A0 {<br>
&gt; + =A0 =A0 =A0 char hotkey[32] =3D {0};<br>
&gt; + =A0 =A0 =A0 grub_snprintf(hotkey, 32, &quot;%d&quot;, key);<br>
&gt; + =A0 =A0 =A0 grub_env_set(&quot;hotkey&quot;, (char*)&amp;hotkey);<br=
>
&gt; + =A0 =A0 =A0 return 1;<br>
&gt; + =A0 =A0 }<br>
<br>
</div>We&#39;ve generally tried to get rid of this kind of static allocatio=
n. =A0Use<br>
grub_xasprintf instead:<br>
<br>
=A0 if (key =3D=3D fnkey)<br>
=A0 =A0 {<br>
=A0 =A0 =A0 char *hotkey =3D grub_xasprintf (&quot;%d&quot;, key);<br>
=A0 =A0 =A0 grub_env_set (&quot;hotkey&quot;, hotkey);<br>
=A0 =A0 =A0 grub_free (hotkey);<br>
=A0 =A0 =A0 return 1;<br>
=A0 =A0 }<br>
<br>
&gt; +int<br>
&gt; +grub_menu_get_hotkey (void)<br>
<br>
This function is only used in this file, so it should be static.<br></block=
quote><div><br>These idea are good and I will do these changes in my patch.=
=A0<br> <br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
Rather than having to configure this explicitly, I have an alternative<br>
suggestion, which ties into my earlier suggestion of making the hotkey<br>
code a bit more shared. =A0Why not have sleep --interruptible look up the<b=
r>
hotkeys configured in the menu and automatically honour any of those?<br>
That way you wouldn&#39;t have to configure hotkeys in two places (grub.cfg=
<br>
and /etc/default/grub). =A0Plus, I&#39;m always more comfortable with patch=
es<br>
that don&#39;t require adding configuration options.<br></blockquote><div><=
br></div><div>Agree with Colin&#39;s points and I will update the patch.<br=
></div><div>By the way I would like to combine --function-key and --interru=
ptible. I think<br>
it is a simple way that sleep.mod always checks ESC for interrupt and f1~f1=
2 for the<br></div><div>hotkey.<br><br></div><div>Thanks for your reviews a=
nd if there is any good suggestion, please feel free to tell me.<br><br>
</div><div>Regards,<br>Franz Hsieh<br></div></div><br></div></div>

--001a11c34a12be0e0f04e6405703--

