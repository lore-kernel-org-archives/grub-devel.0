Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VY9Er-0008AD-2X
	for mharc-grub-devel@gnu.org; Mon, 21 Oct 2013 02:45:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35679)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VY9El-0008A0-5m
	for grub-devel@gnu.org; Mon, 21 Oct 2013 02:45:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VY9Eg-0003Lb-Gx
	for grub-devel@gnu.org; Mon, 21 Oct 2013 02:45:11 -0400
Received: from mail-ea0-f178.google.com ([209.85.215.178]:61708)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <franz.hsieh@canonical.com>) id 1VY9Eg-0003Ib-2r
	for grub-devel@gnu.org; Mon, 21 Oct 2013 02:45:06 -0400
Received: by mail-ea0-f178.google.com with SMTP id a15so3215334eae.37
	for <grub-devel@gnu.org>; Sun, 20 Oct 2013 23:45:04 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=c1qW3AgbKP5PM18mGGMz/PnLuHuPxVprfIEAAyDGErY=;
	b=HdIj5sQQRsShnoq1XmAy/hl/QHZx+UiOLaAmhPZZylJqcKpXGZdD0cgezrXOx45Y5E
	ZMBpzkS5fCVCrsBEZuTWEuTh1l2FtNoFifJWwDa8gfvHV/4vOKxKTftQfzYy7PxAKIPU
	O6lXffMFsEHndKCNwe/rMB+xmg4FYdB+t/lhHsBzW/JhEb3ZljvnhitFHW+sU9URkqU+
	5LDE+8kBOzDvatAElEgTJLhUJZ1XRsK/zKeh86QjgTMkZZ/BonTZUUrRp/21rvwwINyE
	zoZRqGGpJJkg9xzRFLwgF7jfI3X8KnkVbtiuAkE2uKNykQbXCFNQS6becTzPb/nQk5aA
	gVXQ==
X-Gm-Message-State: ALoCoQnf5tGCvcmdFR+qv6/W9cGxt4cGS6dbd7MGUUwot5Y684yw/Yskzp//gg3m4hA9n/4MT84C
MIME-Version: 1.0
X-Received: by 10.14.105.8 with SMTP id j8mr333341eeg.105.1382337904731; Sun,
	20 Oct 2013 23:45:04 -0700 (PDT)
Received: by 10.223.169.136 with HTTP; Sun, 20 Oct 2013 23:45:04 -0700 (PDT)
In-Reply-To: <CACtxs8pzFhEAxjFG3B3ZDY2Y3V=KpsC=sbG_1RHkTTThnowmew@mail.gmail.com>
References: <20130911131804.GA10979@riva.ucam.org>
	<20130911133129.GB10979@riva.ucam.org>
	<CACtxs8r+hzwrBS9Oe8a7V+J83sroz3KhX7A9D_NZ30HsUP7cWA@mail.gmail.com>
	<CACtxs8pWwedHjgwRsShkAVPiYuAq=gyREq--AfUqVEsJHUJhEg@mail.gmail.com>
	<CACtxs8pzFhEAxjFG3B3ZDY2Y3V=KpsC=sbG_1RHkTTThnowmew@mail.gmail.com>
Date: Mon, 21 Oct 2013 14:45:04 +0800
Message-ID: <CACtxs8oYSbV-w=k_kLFWLZwVpPb8M3NhHcrW1OUrkTTZsM72ig@mail.gmail.com>
Subject: Re: [RFC][PATCH] Allow hotkeys to interrupt hidden menu
From: Franz Hsieh <franz.hsieh@canonical.com>
To: grub-devel@gnu.org, phcoder@gmail.com
Content-Type: multipart/mixed; boundary=001a11c290f8c6744b04e93a9f14
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.178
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
X-List-Received-Date: Mon, 21 Oct 2013 06:45:16 -0000

--001a11c290f8c6744b04e93a9f14
Content-Type: multipart/alternative; boundary=001a11c290f8c6744604e93a9f12

--001a11c290f8c6744604e93a9f12
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

Hi Vladimir,
  I don't know if l lose any update from you. Would you give me comments
about
  the latest hotkey patch?

  Summary of the patch:
  * allow function keys / delete / backspace to interrupt sleep and set
'hotkey' variable.
  * remove key aliases structure.
  * using grub_xasprintf instead of grub_snprintf
  * unset the 'hotkey' variable quickly when it is unneeded in
grub_menu_get_hotkey

  Many thanks!

Franz Hsieh

On Mon, Oct 14, 2013 at 2:02 PM, Franz Hsieh <franz.hsieh@canonical.com>wro=
te:

> On 02.10.2013 10:50, Vladimir '=F6-coder/phcoder' Serbinenko wrote:
>
> >>* Hi, there*
> >>* *
> >>*   I had merged the patch for enabling hotkey in grub silent mode to*
> >>* grub-trunk.*
> >>*   The --function-key now has been removed from sleep.mod, now sleep.m=
od will*
> >>*   monitor all function keys, delete, tab and backspace.*
> >>* *
>
> > Have you missed on-going opposition, discussion and improvement
> > proposals from me?
> > I was going to revert the patch but found out that you didn't actually
> > commit it, please see my comments to make it acceptable and don't push =
it.
>
> Sorry I did not say it clearly, I downloaded sources from grub-trunk, add=
 my changes,
> and finished the patch file. I haven't committed the patch to trunk yet.
>
> I looked at the codes, there is no ungetkey function to do like ungetc. S=
o currently
> I made it to read all keys but only accept function keys / delete / backs=
pace and Esc
> keys to interrupt the sleep thread.
>
> Only function keys / delete key / backspace key are allowed for hotkey
>
>
> and will be saved to the hotkey environment variable.
>
>
>
> On Wed, Oct 2, 2013 at 4:03 PM, Franz Hsieh <franz.hsieh@canonical.com>wr=
ote:
>
>> Hi, there
>>
>>   I had merged the patch for enabling hotkey in grub silent mode to
>> grub-trunk.
>>   The --function-key now has been removed from sleep.mod, now sleep.mod
>> will
>>   monitor all function keys, delete, tab and backspace.
>>
>> Thanks!
>>
>> Franz Hsieh
>>
>>
>> On Fri, Sep 13, 2013 at 5:18 PM, Franz Hsieh <franz.hsieh@canonical.com>=
wrote:
>>
>>>
>>>
>>>
>>> On Wed, Sep 11, 2013 at 9:31 PM, Colin Watson <cjwatson@ubuntu.com>wrot=
e:
>>>
>>>> Hi Franz,
>>>>
>>>> Throughout this patch, please take care to adhere to the GRUB coding
>>>> style.  This is definitely an improvement over previous versions I've
>>>> reviewed, but it still has a number of places where functions are call=
ed
>>>> or declared with no space before the opening parenthesis.  That is,
>>>> "function()" should become "function ()".  I know it's a minor point,
>>>> but it makes code much easier to read when it's all in the same style.
>>>>
>>>> On Wed, Sep 11, 2013 at 02:18:04PM +0100, Franz Hsieh (via Colin Watso=
n)
>>>> wrote:
>>>> > +static struct
>>>> > +{
>>>> > +  char *name;
>>>> > +  int key;
>>>> > +} function_key_aliases[] =3D
>>>> > +  {
>>>> > +    {"f1", GRUB_TERM_KEY_F1},
>>>> > +    {"f2", GRUB_TERM_KEY_F2},
>>>> > +    {"f3", GRUB_TERM_KEY_F3},
>>>> > +    {"f4", GRUB_TERM_KEY_F4},
>>>> > +    {"f5", GRUB_TERM_KEY_F5},
>>>> > +    {"f6", GRUB_TERM_KEY_F6},
>>>> > +    {"f7", GRUB_TERM_KEY_F7},
>>>> > +    {"f8", GRUB_TERM_KEY_F8},
>>>> > +    {"f9", GRUB_TERM_KEY_F9},
>>>> > +    {"f10", GRUB_TERM_KEY_F10},
>>>> > +    {"f11", GRUB_TERM_KEY_F11},
>>>> > +    {"f12", GRUB_TERM_KEY_F12},
>>>> > +  };
>>>> > +
>>>>
>>>> This is essentially a copy of hotkey_aliases from
>>>> grub-core/commands/menuentry.c, and there's duplicated lookup code as
>>>> well.  Can you find any way to share it?  Since we certainly don't wan=
t
>>>> to put this in the kernel, and neither the sleep module nor the normal
>>>> module really ought to depend on the other, I suspect that doing so
>>>> would require a new module for shared menu code, which may well be
>>>> overkill for this, but it's worth a look.
>>>>
>>>
>>> I also agree to remove duplicate code, but seems not easy to do it unle=
ss
>>> we have a shared module, right? Well it would take me some time to
>>> evaluate.
>>>
>>> At the very least it would be a good idea to bring the contents of this
>>>> structure into sync with hotkey_aliases and add comments to encourage
>>>> developers to keep them that way.
>>>>
>>>> I think we should also call this kind of thing simply "hotkey"
>>>> consistently across the code, rather than it sometimes being
>>>> "function_key" or "fnkey".
>>>>
>>>
>>>
>>>>
>>>> > +      if (key =3D=3D fnkey)
>>>> > +     {
>>>> > +       char hotkey[32] =3D {0};
>>>> > +       grub_snprintf(hotkey, 32, "%d", key);
>>>> > +       grub_env_set("hotkey", (char*)&hotkey);
>>>> > +       return 1;
>>>> > +     }
>>>>
>>>> We've generally tried to get rid of this kind of static allocation.  U=
se
>>>> grub_xasprintf instead:
>>>>
>>>>   if (key =3D=3D fnkey)
>>>>     {
>>>>       char *hotkey =3D grub_xasprintf ("%d", key);
>>>>       grub_env_set ("hotkey", hotkey);
>>>>       grub_free (hotkey);
>>>>       return 1;
>>>>     }
>>>>
>>>> > +int
>>>> > +grub_menu_get_hotkey (void)
>>>>
>>>> This function is only used in this file, so it should be static.
>>>>
>>>
>>> These idea are good and I will do these changes in my patch.
>>>
>>> Rather than having to configure this explicitly, I have an alternative
>>>> suggestion, which ties into my earlier suggestion of making the hotkey
>>>> code a bit more shared.  Why not have sleep --interruptible look up th=
e
>>>> hotkeys configured in the menu and automatically honour any of those?
>>>> That way you wouldn't have to configure hotkeys in two places (grub.cf=
g
>>>> and /etc/default/grub).  Plus, I'm always more comfortable with patche=
s
>>>> that don't require adding configuration options.
>>>>
>>>
>>> Agree with Colin's points and I will update the patch.
>>> By the way I would like to combine --function-key and --interruptible. =
I
>>> think
>>> it is a simple way that sleep.mod always checks ESC for interrupt and
>>> f1~f12 for the
>>> hotkey.
>>>
>>> Thanks for your reviews and if there is any good suggestion, please fee=
l
>>> free to tell me.
>>>
>>> Regards,
>>> Franz Hsieh
>>>
>>>
>>
>

--001a11c290f8c6744604e93a9f12
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div><div><div>Hi Vladimir,<br>=
</div>=A0 I don&#39;t know if l lose any update from you. Would you give me=
 comments about<br></div>=A0 the latest hotkey patch? <br><br></div><div>=
=A0 Summary of the patch:<br>
</div><div>=A0 * allow function keys / delete / backspace to interrupt slee=
p and set &#39;hotkey&#39; variable.<br></div><div>=A0 * remove key aliases=
 structure.<br></div><div>=A0 * using grub_xasprintf instead of grub_snprin=
tf<br>
</div><div>=A0 * unset the &#39;hotkey&#39; variable quickly when it is unn=
eeded in grub_menu_get_hotkey<br><br>=A0 Many thanks!<br></div><br></div><d=
iv class=3D"gmail_extra">Franz Hsieh<br></div><div class=3D"gmail_extra"><b=
r><div class=3D"gmail_quote">
On Mon, Oct 14, 2013 at 2:02 PM, Franz Hsieh <span dir=3D"ltr">&lt;<a href=
=3D"mailto:franz.hsieh@canonical.com" target=3D"_blank">franz.hsieh@canonic=
al.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><pre sty=
le=3D"line-height:normal;text-indent:0px;letter-spacing:normal;text-align:s=
tart;font-variant:normal;text-transform:none;font-style:normal;font-weight:=
normal;word-spacing:0px">
<div>On 02.10.2013 10:50, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko w=
rote:<br>
&gt;&gt;<i> Hi, there</i>
&gt;&gt;<i> </i>
&gt;&gt;<i>   I had merged the patch for enabling hotkey in grub silent mod=
e to</i>
&gt;&gt;<i> grub-trunk.</i>
&gt;&gt;<i>   The --function-key now has been removed from sleep.mod, now s=
leep.mod will</i>
&gt;&gt;<i>   monitor all function keys, delete, tab and backspace.</i>
&gt;&gt;<i> </i></div>
&gt; Have you missed on-going opposition, discussion and improvement
&gt; proposals from me?
&gt; I was going to revert the patch but found out that you didn&#39;t actu=
ally
&gt; commit it, please see my comments to make it acceptable and don&#39;t =
push it.<br><br></pre><pre style=3D"line-height:normal;text-indent:0px;lett=
er-spacing:normal;text-align:start;font-variant:normal;text-transform:none;=
font-style:normal;font-weight:normal;word-spacing:0px">
Sorry I did not say it clearly, I downloaded sources from grub-trunk, add m=
y changes,<br>and finished the patch file. I haven&#39;t committed the patc=
h to trunk yet.<br></pre><pre style=3D"line-height:normal;text-indent:0px;l=
etter-spacing:normal;text-align:start;font-variant:normal;text-transform:no=
ne;font-style:normal;font-weight:normal;word-spacing:0px">
I looked at the codes, there is no ungetkey function to do like ungetc. So =
currently<br>I made it to read all keys but only accept function keys / del=
ete / backspace and Esc<br>keys to interrupt the sleep thread.<br><br>Only =
function keys / delete key / backspace key are allowed for hotkey<br>


and will be saved to the hotkey environment variable.<br></pre></div><div><=
div><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">On Wed, O=
ct 2, 2013 at 4:03 PM, Franz Hsieh <span dir=3D"ltr">&lt;<a href=3D"mailto:=
franz.hsieh@canonical.com" target=3D"_blank">franz.hsieh@canonical.com</a>&=
gt;</span> wrote:<br>


<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div><di=
v>Hi, there<br><br></div>=A0 I had merged the patch for enabling hotkey in =
grub silent mode to grub-trunk.<br>


</div><div>=A0 The --function-key now has been removed from sleep.mod, now =
sleep.mod will<br>
=A0 monitor all function keys, delete, tab and backspace.<br><br></div><div=
>Thanks!<span><font color=3D"#888888"><br><br></font></span></div><span><fo=
nt color=3D"#888888"><div>Franz Hsieh<br></div>
</font></span></div><div class=3D"gmail_extra"><br><br><div class=3D"gmail_=
quote"><div>On Fri, Sep 13, 2013 at 5:18 PM, Franz Hsieh <span dir=3D"ltr">=
&lt;<a href=3D"mailto:franz.hsieh@canonical.com" target=3D"_blank">franz.hs=
ieh@canonical.com</a>&gt;</span> wrote:<br>



</div><div><div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=
=3D"ltr"><br><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">=
<div><div>
On Wed, Sep 11, 2013 at 9:31 PM, Colin Watson <span dir=3D"ltr">&lt;<a href=
=3D"mailto:cjwatson@ubuntu.com" target=3D"_blank">cjwatson@ubuntu.com</a>&g=
t;</span> wrote:<br>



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
</blockquote></div><br></div></div></div></blockquote></div></div></div>

--001a11c290f8c6744604e93a9f12--
--001a11c290f8c6744b04e93a9f14
Content-Type: application/octet-stream; 
	name="grub2-enable-hotkey-in-silent-mode.patch"
Content-Disposition: attachment; 
	filename="grub2-enable-hotkey-in-silent-mode.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_hn1c06y50

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9jb21tYW5kcy9zbGVlcC5jJwotLS0gYS9ncnVi
LWNvcmUvY29tbWFuZHMvc2xlZXAuYwkyMDEzLTA3LTExIDE0OjAyOjIyICswMDAwCisrKyBiL2dy
dWItY29yZS9jb21tYW5kcy9zbGVlcC5jCTIwMTMtMTAtMDEgMDg6MTg6MjQgKzAwMDAKQEAgLTI0
LDYgKzI0LDcgQEAKICNpbmNsdWRlIDxncnViL21pc2MuaD4KICNpbmNsdWRlIDxncnViL2V4dGNt
ZC5oPgogI2luY2x1ZGUgPGdydWIvaTE4bi5oPgorI2luY2x1ZGUgPGdydWIvZW52Lmg+CiAKIEdS
VUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKIApAQCAtNDYsMTggKzQ3LDU2IEBACiAgIGdydWJf
cmVmcmVzaCAoKTsKIH0KIAorc3RhdGljIGludAorZ3J1Yl9jaGVja19ob3RrZXkoaW50IGhvdGtl
eSkKK3sKKyAgc3dpdGNoIChob3RrZXkpCisgICAgeworICAgIGNhc2UgR1JVQl9URVJNX0tFWV9G
MToKKyAgICBjYXNlIEdSVUJfVEVSTV9LRVlfRjI6CisgICAgY2FzZSBHUlVCX1RFUk1fS0VZX0Yz
OgorICAgIGNhc2UgR1JVQl9URVJNX0tFWV9GNDoKKyAgICBjYXNlIEdSVUJfVEVSTV9LRVlfRjU6
CisgICAgY2FzZSBHUlVCX1RFUk1fS0VZX0Y2OgorICAgIGNhc2UgR1JVQl9URVJNX0tFWV9GNzoK
KyAgICBjYXNlIEdSVUJfVEVSTV9LRVlfRjg6CisgICAgY2FzZSBHUlVCX1RFUk1fS0VZX0Y5Ogor
ICAgIGNhc2UgR1JVQl9URVJNX0tFWV9GMTA6CisgICAgY2FzZSBHUlVCX1RFUk1fS0VZX0YxMToK
KyAgICBjYXNlIEdSVUJfVEVSTV9LRVlfRjEyOgorICAgIGNhc2UgR1JVQl9URVJNX0tFWV9EQzoK
KyAgICBjYXNlIEdSVUJfVEVSTV9CQUNLU1BBQ0U6CisgICAgY2FzZSBHUlVCX1RFUk1fVEFCOgor
ICAgICAgcmV0dXJuIDE7CisgICAgfQorCisgIHJldHVybiAwOworfQorCiAvKiBCYXNlZCBvbiBn
cnViX21pbGxpc2xlZXAoKSBmcm9tIGtlcm4vZ2VuZXJpYy9taWxsaXNsZWVwLmMuICAqLwogc3Rh
dGljIGludAogZ3J1Yl9pbnRlcnJ1cHRpYmxlX21pbGxpc2xlZXAgKGdydWJfdWludDMyX3QgbXMp
CiB7CiAgIGdydWJfdWludDY0X3Qgc3RhcnQ7CisgIGludCBrZXkgPSAwOwogCiAgIHN0YXJ0ID0g
Z3J1Yl9nZXRfdGltZV9tcyAoKTsKIAogICB3aGlsZSAoZ3J1Yl9nZXRfdGltZV9tcyAoKSAtIHN0
YXJ0IDwgbXMpCi0gICAgaWYgKGdydWJfZ2V0a2V5X25vYmxvY2sgKCkgPT0gR1JVQl9URVJNX0VT
QykKLSAgICAgIHJldHVybiAxOworICAgIHsKKyAgICAgIGtleSA9IGdydWJfZ2V0a2V5X25vYmxv
Y2sgKCk7CisgICAgICBpZiAoa2V5ID09IEdSVUJfVEVSTV9FU0MpCisJcmV0dXJuIDE7CiAKKyAg
ICAgIGlmIChncnViX2NoZWNrX2hvdGtleShrZXkpKQorCXsKKwkgIGNoYXIgKmhvdGtleSA9IGdy
dWJfeGFzcHJpbnRmICgiJWQiLCBrZXkpOworCSAgZ3J1Yl9lbnZfc2V0ICgiaG90a2V5IiwgaG90
a2V5KTsKKwkgIGdydWJfZnJlZSAoaG90a2V5KTsKKwkgIHJldHVybiAxOworCX0KKyAgICB9Cisg
CiAgIHJldHVybiAwOwogfQogCgo9PT0gbW9kaWZpZWQgZmlsZSAnZ3J1Yi1jb3JlL25vcm1hbC9t
ZW51LmMnCi0tLSBhL2dydWItY29yZS9ub3JtYWwvbWVudS5jCTIwMTMtMDYtMDcgMTY6MzY6NDIg
KzAwMDAKKysrIGIvZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMJMjAxMy0xMC0wMSAwMzoyNToxNiAr
MDAwMApAQCAtOTksNiArOTksMzQgQEAKICAgcmV0dXJuIHRpbWVvdXQ7CiB9CiAKKy8qIEdldCBo
b3RrZXkgZnJvbSBlbnZpcm9ubWVudCB2YXJpYWJsZXMgKi8KK2ludAorZ3J1Yl9tZW51X2dldF9o
b3RrZXkgKHZvaWQpCit7CisgIGNvbnN0IGNoYXIgKnZhbDsKKyAgaW50IGhvdGtleTsKKworICB2
YWwgPSBncnViX2Vudl9nZXQgKCJob3RrZXkiKTsKKyAgaWYgKCEgdmFsKQorICAgIHJldHVybiAt
MTsKKworICBncnViX2Vycm9yX3B1c2goKTsKKworICBob3RrZXkgPSAoaW50KSBncnViX3N0cnRv
dWwgKHZhbCwgMCwgMTApOworCisgIC8qIElmIHRoZSB2YWx1ZSBpcyBpbnZhbGlkLCByZXR1cm4g
LTEuICAqLworICBpZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FKQorICAgIHsKKyAgICAg
IGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworICAgICAgaG90a2V5ID0gLTE7CisgICAgfQor
CisgIGdydWJfZW52X3Vuc2V0ICgiaG90a2V5Iik7CisgIGdydWJfZXJyb3JfcG9wICgpOworCisg
IHJldHVybiBob3RrZXk7Cit9CisKIC8qIFNldCBjdXJyZW50IHRpbWVvdXQgaW4gdGhlIHZhcmlh
YmxlICJ0aW1lb3V0Ii4gICovCiB2b2lkCiBncnViX21lbnVfc2V0X3RpbWVvdXQgKGludCB0aW1l
b3V0KQpAQCAtNDg4LDYgKzUxNiwyMSBAQAogICByZXR1cm4gZW50cnk7CiB9CiAKK3N0YXRpYyBp
bnQKK2dldF9tZW51ZW50cnlfYnlfaG90a2V5KGdydWJfbWVudV90IG1lbnUsIGludCBob3RrZXkp
Cit7CisgIGdydWJfbWVudV9lbnRyeV90IGVudHJ5OworICBpbnQgaTsKKyAgZm9yIChpID0gMCwg
ZW50cnkgPSBtZW51LT5lbnRyeV9saXN0OyBpIDwgbWVudS0+c2l6ZTsKKyAgICAgICBpKyssIGVu
dHJ5ID0gZW50cnktPm5leHQpCisgICAgaWYgKGVudHJ5LT5ob3RrZXkgPT0gaG90a2V5KQorICAg
ICAgeworICAgICAgICBtZW51X2ZpbmkgKCk7CisJcmV0dXJuIGk7CisgICAgICB9CisgIHJldHVy
biAwOworfQorCiAjZGVmaW5lIEdSVUJfTUVOVV9QQUdFX1NJWkUgMTAKIAogLyogU2hvdyB0aGUg
bWVudSBhbmQgaGFuZGxlIG1lbnUgZW50cnkgc2VsZWN0aW9uLiAgUmV0dXJucyB0aGUgbWVudSBl
bnRyeQpAQCAtNTAyLDE0ICs1NDUsMjQgQEAKICAgZ3J1Yl91aW50NjRfdCBzYXZlZF90aW1lOwog
ICBpbnQgZGVmYXVsdF9lbnRyeSwgY3VycmVudF9lbnRyeTsKICAgaW50IHRpbWVvdXQ7CisgIGlu
dCBob3RrZXkgPSAwOwogCiAgIGRlZmF1bHRfZW50cnkgPSBnZXRfZW50cnlfbnVtYmVyIChtZW51
LCAiZGVmYXVsdCIpOworICBob3RrZXkgPSBncnViX21lbnVfZ2V0X2hvdGtleSAoKTsKIAogICAv
KiBJZiBERUZBVUxUX0VOVFJZIGlzIG5vdCB3aXRoaW4gdGhlIG1lbnUgZW50cmllcywgZmFsbCBi
YWNrIHRvCiAgICAgIHRoZSBmaXJzdCBlbnRyeS4gICovCiAgIGlmIChkZWZhdWx0X2VudHJ5IDwg
MCB8fCBkZWZhdWx0X2VudHJ5ID49IG1lbnUtPnNpemUpCiAgICAgZGVmYXVsdF9lbnRyeSA9IDA7
CiAKKyAgLyogY2hlY2sgaWYgaG90a2V5IGlzIHNldCAqLworICBpZiAoaG90a2V5ID4gMCAmJgor
ICAgICAgKGN1cnJlbnRfZW50cnkgPSBnZXRfbWVudWVudHJ5X2J5X2hvdGtleShtZW51LCBob3Rr
ZXkpKSA+IDApCisgICAgeworICAgICAgKmF1dG9fYm9vdCA9IDE7CisgICAgICByZXR1cm4gY3Vy
cmVudF9lbnRyeTsKKyAgICB9CisKICAgLyogSWYgdGltZW91dCBpcyAwLCBkcmF3aW5nIGlzIHBv
aW50bGVzcyAoYW5kIHVnbHkpLiAgKi8KICAgaWYgKGdydWJfbWVudV9nZXRfdGltZW91dCAoKSA9
PSAwKQogICAgIHsKQEAgLTY1MiwxOSArNzA1LDE1IEBACiAJICAgICAgZ290byByZWZyZXNoOwog
CiAJICAgIGRlZmF1bHQ6Ci0JICAgICAgewotCQlncnViX21lbnVfZW50cnlfdCBlbnRyeTsKLQkJ
aW50IGk7Ci0JCWZvciAoaSA9IDAsIGVudHJ5ID0gbWVudS0+ZW50cnlfbGlzdDsgaSA8IG1lbnUt
PnNpemU7Ci0JCSAgICAgaSsrLCBlbnRyeSA9IGVudHJ5LT5uZXh0KQotCQkgIGlmIChlbnRyeS0+
aG90a2V5ID09IGMpCi0JCSAgICB7Ci0JCSAgICAgIG1lbnVfZmluaSAoKTsKLQkJICAgICAgKmF1
dG9fYm9vdCA9IDA7Ci0JCSAgICAgIHJldHVybiBpOwotCQkgICAgfQotCSAgICAgIH0KLQkgICAg
ICBicmVhazsKKyAgICAgICAgICAgICAgeworICAgICAgICAgICAgICAgIGludCBlbnRyeSA9IGdl
dF9tZW51ZW50cnlfYnlfaG90a2V5KG1lbnUsIGMpOworICAgICAgICAgICAgICAgIGlmIChlbnRy
eSA+IDApCisgICAgICAgICAgICAgICAgICB7CisgICAgICAgICAgICAgICAgICAgICphdXRvX2Jv
b3QgPSAwOworICAgICAgICAgICAgICAgICAgICByZXR1cm4gZW50cnk7CisgICAgICAgICAgICAg
ICAgICB9CisgICAgICAgICAgICAgIH0KKyAJICAgICAgYnJlYWs7CiAJICAgIH0KIAl9CiAgICAg
fQoKPT09IG1vZGlmaWVkIGZpbGUgJ2luY2x1ZGUvZ3J1Yi9tZW51LmgnCi0tLSBhL2luY2x1ZGUv
Z3J1Yi9tZW51LmgJMjAxMi0wMy0wNCAxMzo1NToxMyArMDAwMAorKysgYi9pbmNsdWRlL2dydWIv
bWVudS5oCTIwMTMtMTAtMDEgMDM6MjQ6MDIgKzAwMDAKQEAgLTk2LDYgKzk2LDcgQEAKIAogZ3J1
Yl9tZW51X2VudHJ5X3QgZ3J1Yl9tZW51X2dldF9lbnRyeSAoZ3J1Yl9tZW51X3QgbWVudSwgaW50
IG5vKTsKIGludCBncnViX21lbnVfZ2V0X3RpbWVvdXQgKHZvaWQpOworaW50IGdydWJfbWVudV9n
ZXRfaG90a2V5ICh2b2lkKTsKIHZvaWQgZ3J1Yl9tZW51X3NldF90aW1lb3V0IChpbnQgdGltZW91
dCk7CiB2b2lkIGdydWJfbWVudV9lbnRyeV9ydW4gKGdydWJfbWVudV9lbnRyeV90IGVudHJ5KTsK
IGludCBncnViX21lbnVfZ2V0X2RlZmF1bHRfZW50cnlfaW5kZXggKGdydWJfbWVudV90IG1lbnUp
OwoK
--001a11c290f8c6744b04e93a9f14--

