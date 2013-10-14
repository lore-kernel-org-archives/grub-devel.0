Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVbFD-0006FU-IQ
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 02:03:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45167)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VVbF7-0006FK-B2
	for grub-devel@gnu.org; Mon, 14 Oct 2013 02:03:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VVbF2-0002fu-3n
	for grub-devel@gnu.org; Mon, 14 Oct 2013 02:03:01 -0400
Received: from mail-ee0-f54.google.com ([74.125.83.54]:51257)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VVbF1-0002fh-Pt
	for grub-devel@gnu.org; Mon, 14 Oct 2013 02:02:56 -0400
Received: by mail-ee0-f54.google.com with SMTP id e53so3115413eek.41
	for <grub-devel@gnu.org>; Sun, 13 Oct 2013 23:02:54 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=B/rAb+sIPFnF9q4IVNniXF6HfmPe2a14YRk07yUAogE=;
	b=c02d8xBkTZNSf/j4CjiT8ci1u6/OPzhOXYXVMeOz4Ij8h+Tf+obaSE2DJayGM3nR3p
	9DIIgGVFWSrmFmtVZlV1vlAWZGrWG6Xk4bR72cvfVydw8RUCm0zNUDhSOXCnd3qaSJV6
	3li1Y1nkuww6G3Q7zMVJ+qIVakX1p7XcRe9ZggbrKGVtptjWFxDLhklCNz/JZMhUdWDY
	tt/NojiyOO5lfbKFR1yTZAo52dJbmgx+9w+7vRwJTb55zE/QfMiZ8UgzGR9fjmHblpyc
	KmGC0aJRTtdOF7osPREHqU4gzevmR6f7zjnthzDTAgJXmFztTsRPJ6472XAyV0IqYp5Z
	mKcg==
X-Gm-Message-State: ALoCoQl/1wsjcF/xBM7ORUHpPkLMNjprRuJLi7t7ykuGMa4N254vFFYOQonJY+WzdrLWl7NObZv6
MIME-Version: 1.0
X-Received: by 10.15.43.13 with SMTP id w13mr53281762eev.37.1381730574552;
	Sun, 13 Oct 2013 23:02:54 -0700 (PDT)
Received: by 10.223.169.136 with HTTP; Sun, 13 Oct 2013 23:02:54 -0700 (PDT)
In-Reply-To: <CACtxs8pWwedHjgwRsShkAVPiYuAq=gyREq--AfUqVEsJHUJhEg@mail.gmail.com>
References: <20130911131804.GA10979@riva.ucam.org>
	<20130911133129.GB10979@riva.ucam.org>
	<CACtxs8r+hzwrBS9Oe8a7V+J83sroz3KhX7A9D_NZ30HsUP7cWA@mail.gmail.com>
	<CACtxs8pWwedHjgwRsShkAVPiYuAq=gyREq--AfUqVEsJHUJhEg@mail.gmail.com>
Date: Mon, 14 Oct 2013 14:02:54 +0800
Message-ID: <CACtxs8pzFhEAxjFG3B3ZDY2Y3V=KpsC=sbG_1RHkTTThnowmew@mail.gmail.com>
Subject: Re: [RFC][PATCH] Allow hotkeys to interrupt hidden menu
From: Franz Hsieh <franz.hsieh@canonical.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e01681f7e125fb504e8ad38d6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.54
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
X-List-Received-Date: Mon, 14 Oct 2013 06:03:06 -0000

--089e01681f7e125fb504e8ad38d6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 02.10.2013 10:50, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>* Hi, there*
>>* *
>>*   I had merged the patch for enabling hotkey in grub silent mode to*
>>* grub-trunk.*
>>*   The --function-key now has been removed from sleep.mod, now sleep.mod=
 will*
>>*   monitor all function keys, delete, tab and backspace.*
>>* *
> Have you missed on-going opposition, discussion and improvement
> proposals from me?
> I was going to revert the patch but found out that you didn't actually
> commit it, please see my comments to make it acceptable and don't push it=
.

Sorry I did not say it clearly, I downloaded sources from grub-trunk,
add my changes,
and finished the patch file. I haven't committed the patch to trunk yet.

I looked at the codes, there is no ungetkey function to do like
ungetc. So currently
I made it to read all keys but only accept function keys / delete /
backspace and Esc
keys to interrupt the sleep thread.

Only function keys / delete key / backspace key are allowed for hotkey
and will be saved to the hotkey environment variable.



On Wed, Oct 2, 2013 at 4:03 PM, Franz Hsieh <franz.hsieh@canonical.com>wrot=
e:

> Hi, there
>
>   I had merged the patch for enabling hotkey in grub silent mode to
> grub-trunk.
>   The --function-key now has been removed from sleep.mod, now sleep.mod
> will
>   monitor all function keys, delete, tab and backspace.
>
> Thanks!
>
> Franz Hsieh
>
>
> On Fri, Sep 13, 2013 at 5:18 PM, Franz Hsieh <franz.hsieh@canonical.com>w=
rote:
>
>>
>>
>>
>> On Wed, Sep 11, 2013 at 9:31 PM, Colin Watson <cjwatson@ubuntu.com>wrote=
:
>>
>>> Hi Franz,
>>>
>>> Throughout this patch, please take care to adhere to the GRUB coding
>>> style.  This is definitely an improvement over previous versions I've
>>> reviewed, but it still has a number of places where functions are calle=
d
>>> or declared with no space before the opening parenthesis.  That is,
>>> "function()" should become "function ()".  I know it's a minor point,
>>> but it makes code much easier to read when it's all in the same style.
>>>
>>> On Wed, Sep 11, 2013 at 02:18:04PM +0100, Franz Hsieh (via Colin Watson=
)
>>> wrote:
>>> > +static struct
>>> > +{
>>> > +  char *name;
>>> > +  int key;
>>> > +} function_key_aliases[] =3D
>>> > +  {
>>> > +    {"f1", GRUB_TERM_KEY_F1},
>>> > +    {"f2", GRUB_TERM_KEY_F2},
>>> > +    {"f3", GRUB_TERM_KEY_F3},
>>> > +    {"f4", GRUB_TERM_KEY_F4},
>>> > +    {"f5", GRUB_TERM_KEY_F5},
>>> > +    {"f6", GRUB_TERM_KEY_F6},
>>> > +    {"f7", GRUB_TERM_KEY_F7},
>>> > +    {"f8", GRUB_TERM_KEY_F8},
>>> > +    {"f9", GRUB_TERM_KEY_F9},
>>> > +    {"f10", GRUB_TERM_KEY_F10},
>>> > +    {"f11", GRUB_TERM_KEY_F11},
>>> > +    {"f12", GRUB_TERM_KEY_F12},
>>> > +  };
>>> > +
>>>
>>> This is essentially a copy of hotkey_aliases from
>>> grub-core/commands/menuentry.c, and there's duplicated lookup code as
>>> well.  Can you find any way to share it?  Since we certainly don't want
>>> to put this in the kernel, and neither the sleep module nor the normal
>>> module really ought to depend on the other, I suspect that doing so
>>> would require a new module for shared menu code, which may well be
>>> overkill for this, but it's worth a look.
>>>
>>
>> I also agree to remove duplicate code, but seems not easy to do it unles=
s
>> we have a shared module, right? Well it would take me some time to
>> evaluate.
>>
>> At the very least it would be a good idea to bring the contents of this
>>> structure into sync with hotkey_aliases and add comments to encourage
>>> developers to keep them that way.
>>>
>>> I think we should also call this kind of thing simply "hotkey"
>>> consistently across the code, rather than it sometimes being
>>> "function_key" or "fnkey".
>>>
>>
>>
>>>
>>> > +      if (key =3D=3D fnkey)
>>> > +     {
>>> > +       char hotkey[32] =3D {0};
>>> > +       grub_snprintf(hotkey, 32, "%d", key);
>>> > +       grub_env_set("hotkey", (char*)&hotkey);
>>> > +       return 1;
>>> > +     }
>>>
>>> We've generally tried to get rid of this kind of static allocation.  Us=
e
>>> grub_xasprintf instead:
>>>
>>>   if (key =3D=3D fnkey)
>>>     {
>>>       char *hotkey =3D grub_xasprintf ("%d", key);
>>>       grub_env_set ("hotkey", hotkey);
>>>       grub_free (hotkey);
>>>       return 1;
>>>     }
>>>
>>> > +int
>>> > +grub_menu_get_hotkey (void)
>>>
>>> This function is only used in this file, so it should be static.
>>>
>>
>> These idea are good and I will do these changes in my patch.
>>
>> Rather than having to configure this explicitly, I have an alternative
>>> suggestion, which ties into my earlier suggestion of making the hotkey
>>> code a bit more shared.  Why not have sleep --interruptible look up the
>>> hotkeys configured in the menu and automatically honour any of those?
>>> That way you wouldn't have to configure hotkeys in two places (grub.cfg
>>> and /etc/default/grub).  Plus, I'm always more comfortable with patches
>>> that don't require adding configuration options.
>>>
>>
>> Agree with Colin's points and I will update the patch.
>> By the way I would like to combine --function-key and --interruptible. I
>> think
>> it is a simple way that sleep.mod always checks ESC for interrupt and
>> f1~f12 for the
>> hotkey.
>>
>> Thanks for your reviews and if there is any good suggestion, please feel
>> free to tell me.
>>
>> Regards,
>> Franz Hsieh
>>
>>
>

--089e01681f7e125fb504e8ad38d6
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><pre style=3D"color:rgb(0,0,0);font-style:normal;font-vari=
ant:normal;font-weight:normal;letter-spacing:normal;line-height:normal;text=
-align:start;text-indent:0px;text-transform:none;word-spacing:0px">On 02.10=
.2013 10:50, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko wrote:<br>
&gt;&gt;<i> Hi, there</i>
&gt;&gt;<i> </i>
&gt;&gt;<i>   I had merged the patch for enabling hotkey in grub silent mod=
e to</i>
&gt;&gt;<i> grub-trunk.</i>
&gt;&gt;<i>   The --function-key now has been removed from sleep.mod, now s=
leep.mod will</i>
&gt;&gt;<i>   monitor all function keys, delete, tab and backspace.</i>
&gt;&gt;<i> </i>
&gt; Have you missed on-going opposition, discussion and improvement
&gt; proposals from me?
&gt; I was going to revert the patch but found out that you didn&#39;t actu=
ally
&gt; commit it, please see my comments to make it acceptable and don&#39;t =
push it.<br><br></pre><pre style=3D"color:rgb(0,0,0);font-style:normal;font=
-variant:normal;font-weight:normal;letter-spacing:normal;line-height:normal=
;text-align:start;text-indent:0px;text-transform:none;word-spacing:0px">
Sorry I did not say it clearly, I downloaded sources from grub-trunk, add m=
y changes,<br>and finished the patch file. I haven&#39;t committed the patc=
h to trunk yet.<br></pre><pre style=3D"color:rgb(0,0,0);font-style:normal;f=
ont-variant:normal;font-weight:normal;letter-spacing:normal;line-height:nor=
mal;text-align:start;text-indent:0px;text-transform:none;word-spacing:0px">
I looked at the codes, there is no ungetkey function to do like ungetc. So =
currently<br>I made it to read all keys but only accept function keys / del=
ete / backspace and Esc<br>keys to interrupt the sleep thread.<br><br>Only =
function keys / delete key / backspace key are allowed for hotkey<br>
and will be saved to the hotkey environment variable.<br></pre></div><div c=
lass=3D"gmail_extra"><br><br><div class=3D"gmail_quote">On Wed, Oct 2, 2013=
 at 4:03 PM, Franz Hsieh <span dir=3D"ltr">&lt;<a href=3D"mailto:franz.hsie=
h@canonical.com" target=3D"_blank">franz.hsieh@canonical.com</a>&gt;</span>=
 wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div><div>Hi, there<br><br>=
</div>=A0 I had merged the patch for enabling hotkey in grub silent mode to=
 grub-trunk.<br>
</div><div>=A0 The --function-key now has been removed from sleep.mod, now =
sleep.mod will<br>
=A0 monitor all function keys, delete, tab and backspace.<br><br></div><div=
>Thanks!<span class=3D"HOEnZb"><font color=3D"#888888"><br><br></font></spa=
n></div><span class=3D"HOEnZb"><font color=3D"#888888"><div>Franz Hsieh<br>=
</div>
</font></span></div><div class=3D"gmail_extra"><br><br><div class=3D"gmail_=
quote"><div class=3D"im">On Fri, Sep 13, 2013 at 5:18 PM, Franz Hsieh <span=
 dir=3D"ltr">&lt;<a href=3D"mailto:franz.hsieh@canonical.com" target=3D"_bl=
ank">franz.hsieh@canonical.com</a>&gt;</span> wrote:<br>

</div><div><div class=3D"h5"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr=
"><br><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote"><div><d=
iv>On Wed, Sep 11, 2013 at 9:31 PM, Colin Watson <span dir=3D"ltr">&lt;<a h=
ref=3D"mailto:cjwatson@ubuntu.com" target=3D"_blank">cjwatson@ubuntu.com</a=
>&gt;</span> wrote:<br>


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
<div>&gt; +static struct<br>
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
v></div></div><div>I also agree to remove duplicate code, but seems not eas=
y to do it unless<br>we have a shared module, right? Well it would take me =
some time to evaluate.<br>


 <br></div><div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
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
<div><br>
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
quote></div><div><br>These idea are good and I will do these changes in my =
patch.=A0<br> <br></div><div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex">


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
br></div></div><div>Agree with Colin&#39;s points and I will update the pat=
ch.<br></div><div>By the way I would like to combine --function-key and --i=
nterruptible. I think<br>


it is a simple way that sleep.mod always checks ESC for interrupt and f1~f1=
2 for the<br></div><div>hotkey.<br><br></div><div>Thanks for your reviews a=
nd if there is any good suggestion, please feel free to tell me.<br><br>


</div><div>Regards,<br>Franz Hsieh<br></div></div><br></div></div>
</blockquote></div></div></div><br></div>
</blockquote></div><br></div>

--089e01681f7e125fb504e8ad38d6--

