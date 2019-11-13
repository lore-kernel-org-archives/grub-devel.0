Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iUr3I-0001L5-TQ
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2019 06:43:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59543)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iUr3G-0001Gz-78
 for grub-devel@gnu.org; Wed, 13 Nov 2019 06:43:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iUr3E-0001C3-Vf
 for grub-devel@gnu.org; Wed, 13 Nov 2019 06:43:10 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:40282)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iUr3E-0001BI-LC
 for grub-devel@gnu.org; Wed, 13 Nov 2019 06:43:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36550 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1903907AbfKMLnC (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 Nov 2019 12:43:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 Nov 2019 12:43:00 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Max Tottenham via Grub-devel <grub-devel@gnu.org>
Cc: Patrick Steinhardt <ps@pks.im>, Max Tottenham <mtottenh@akamai.com>
Subject: Re: [PATCH v2 2/6] json: Implement wrapping interface
Message-ID: <20191113114300.h55pvp4tqvk4a4fj@tomti.i.net-space.pl>
References: <20191105125438.GA20442@lon-lp55b.london.corp.akamai.com>
 <20191105131213.GA177916@ncase>
 <20191106115319.wx2qowxk22xo4zot@tomti.i.net-space.pl>
 <20191106145752.GE20442@lon-lp55b.london.corp.akamai.com>
 <20191106202052.GA93095@ncase>
 <20191107025130.GA64831@lon-mpk47.lan>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191107025130.GA64831@lon-mpk47.lan>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Nov 2019 11:43:11 -0000

On Thu, Nov 07, 2019 at 02:51:30AM +0000, Max Tottenham via Grub-devel wrote:
> On 11/06, Patrick Steinhardt wrote:
> > On Wed, Nov 06, 2019 at 02:57:52PM +0000, Max Tottenham wrote:
> > > On 11/06, Daniel Kiper wrote:
> > > > On Tue, Nov 05, 2019 at 02:12:13PM +0100, Patrick Steinhardt wrote:
> > > > > On Tue, Nov 05, 2019 at 12:54:38PM +0000, Max Tottenham via Grub-devel wrote:
> > > > > > On 11/05, Patrick Steinhardt wrote:
> > > > > > > +grub_err_t
> > > > > > > +grub_json_parse (grub_json_t **out, const char *string, grub_size_t string_len)
> > > > > > > +{
> > > > > > > +  grub_size_t ntokens = 128;
> > > > > > > +  grub_json_t *json = NULL;
> > > > > > > +  jsmn_parser parser;
> > > > > > > +  grub_err_t err;
> > > > > > > +  int jsmn_err;
> > > > > > > +
> > > > > > > +  json = grub_zalloc (sizeof (*json));
> > > > > > > +  if (!json)
> > > > > > > +    return GRUB_ERR_OUT_OF_MEMORY;
> > > > > > > +  json->idx = 0;
> > > > > > > +  json->string = grub_strndup (string, string_len);
> > > > > >
> > > > > > I'm assuming the idea here is to ensure that the lifetime of the
> > > > > > returned grub_json_t doesn't depend on the lifetime of the input string?
> > > > > >
> > > > > > This concerns me a little bit, from a quick scan - given your usage of
> > > > > > grub_json_parse in the luks2 module it appears that json_header (the
> > > > > > underlying input string) will always outlive the json object.
> > > > > >
> > > > > > In which case, as there are no other existing users, we may want to make
> > > > > > the API contract "The lifetime/validity of the returned object is bound
> > > > > > by that of the input string", if we can comment/document that clearly
> > > > > > then there is no need for this extra allocation and we can simply do:
> > > > > >
> > > > > >     json->string = string;
> > > > > >
> > > > > >
> > > > > > Thoughts?
> > > > >
> > > > > Thing is that the parser needs to modify the string. This is kind
> > > > > of an optimization in order to avoid the need for calling
> > > > > `strdup` when returning a string, e.g. in `grub_json_getstring`.
> > > > > We just modify the underlying string to have a '\0' in the right
> > > > > place and then return it directly. It might feel weird to callers
> > > > > that the parsed string is getting modified under their hands,
> > > > > which is why I decided to just `strdup` it.
> > >
> > > Hmm I see, I suppose one final alternative would be to create a more
> > > difficult to use API that requires the caller to provide the memory for
> > > the resulting string (which would involve providing an interface to
> > > supply information about the length of memory required).
> > >
> > > Something like:
> > >
> > >     char buff[DEFAULT_LEN] = { 0 };
> > >     char *type;
> > >     grub_err_t err = grub_json_getstring(NULL, keyslot, "type", &size);
> > >     type = size < DEFAULT_LEN ? buff : grub_zmalloc(size);
> > >     grub_json_getstring(type, keyslot "type", &size);
> > >     ...
> > >
> > > Although now that I mention that it seems like it's just a pain to get
> > > right/use, so I think we can probably just discount that one out of
> > > hand.
> > >
> >
> > Yeah, this looks a bit error prone to use. I'd say we should
> > agree either on using and modifying the string passed in by the
> > caller originally or a copy thereof. Advantage of using the
> > former is that the caller can decide for himself when a copy is
> > needed after all, which is not possible in the latter. So maybe
> > just avoid the copy and put some nice documentation into
> > "json.h"?
>
> My preference would be the former but I'd be curious to hear what Daniel
> et. al think.

The former makes sense for me too. So, "just avoid the copy and put some
nice documentation into json.h" and maybe into docs/grub-dev.texi.

Daniel

