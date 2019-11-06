Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSMl1-0003bl-GO
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 09:58:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37413)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mtottenh@akamai.com>) id 1iSMkx-0003UF-P7
 for grub-devel@gnu.org; Wed, 06 Nov 2019 09:58:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iSMkv-00080z-3u
 for grub-devel@gnu.org; Wed, 06 Nov 2019 09:57:58 -0500
Received: from mx0b-00190b01.pphosted.com ([2620:100:9005:57f::1]:19746)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iSMku-00080g-FG
 for grub-devel@gnu.org; Wed, 06 Nov 2019 09:57:57 -0500
Received: from pps.filterd (m0122330.ppops.net [127.0.0.1])
 by mx0b-00190b01.pphosted.com (8.16.0.42/8.16.0.42) with SMTP id
 xA6EvOqP003959; Wed, 6 Nov 2019 14:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=jan2016.eng;
 bh=IHoty3oRLm07TFoII4opwtfS9HyZTDQjEkZ/Tgq07RU=;
 b=m0GDuT8pqzlBUu19uygFAKyCJ/8OQcmgK2mapxtHJg5JRpP8jD7us7S/IAou2H19fAFk
 QLdtJMgGo1wknkCtealvUvxaAhrUHz23A6V4zMBS8gQt5opqFlLuZmu0Uu5RjltDg63z
 aTKEwNeYEK/tozH380RlMgOIN0dEKs1EMjYnGdkqceBbUc/xlz2EsIdxKoXrAkB3Iheh
 Rz0IM3wD9QYDzFBMsw6K9En2QuyG0jBukxeEb1MtkKYZw9xc0gyGaB8lpIHlhM6Ngg/r
 VKJ1rPYLVnT8VfjXo4DSpgsFW2ZmKJnMrEbly1ecMV+7/m0GyC7/qRB9fmb3ZW2x99b8 Iw== 
Received: from prod-mail-ppoint2 (prod-mail-ppoint2.akamai.com [184.51.33.19]
 (may be forged))
 by mx0b-00190b01.pphosted.com with ESMTP id 2w14yst6su-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 06 Nov 2019 14:57:54 +0000
Received: from pps.filterd (prod-mail-ppoint2.akamai.com [127.0.0.1])
 by prod-mail-ppoint2.akamai.com (8.16.0.27/8.16.0.27) with SMTP id
 xA6EmPEd011593; Wed, 6 Nov 2019 09:57:53 -0500
Received: from email.msg.corp.akamai.com ([172.27.123.33])
 by prod-mail-ppoint2.akamai.com with ESMTP id 2w154wwwm8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT);
 Wed, 06 Nov 2019 09:57:53 -0500
Received: from usma1ex-cas4.msg.corp.akamai.com (172.27.123.57) by
 usma1ex-dag3mb5.msg.corp.akamai.com (172.27.123.55) with Microsoft SMTP
 Server (TLS) id 15.0.1473.3; Wed, 6 Nov 2019 09:57:52 -0500
Received: from lon-lp55b.london.corp.akamai.com (172.29.67.77) by
 usma1ex-cas4.msg.corp.akamai.com (172.27.123.57) with Microsoft SMTP Server
 id 15.0.1473.3 via Frontend Transport; Wed, 6 Nov 2019 06:57:52 -0800
Received: by lon-lp55b.london.corp.akamai.com (Postfix, from userid 37336)
 id 0C776E0253; Wed,  6 Nov 2019 14:57:52 +0000 (GMT)
Date: Wed, 6 Nov 2019 14:57:52 +0000
From: Max Tottenham <mtottenh@akamai.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: Patrick Steinhardt <ps@pks.im>, The development of GNU GRUB
 <grub-devel@gnu.org>
Subject: Re: [PATCH v2 2/6] json: Implement wrapping interface
Message-ID: <20191106145752.GE20442@lon-lp55b.london.corp.akamai.com>
References: <20191105125438.GA20442@lon-lp55b.london.corp.akamai.com>
 <20191105131213.GA177916@ncase>
 <20191106115319.wx2qowxk22xo4zot@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20191106115319.wx2qowxk22xo4zot@tomti.i.net-space.pl>
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-06_04:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=5
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1911060146
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.95,18.0.572
 definitions=2019-11-06_04:2019-11-06,2019-11-06 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 spamscore=0
 suspectscore=5 adultscore=0 malwarescore=0 mlxlogscore=999 clxscore=1015
 bulkscore=0 phishscore=0 lowpriorityscore=0 mlxscore=0 impostorscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-1908290000
 definitions=main-1911060148
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2620:100:9005:57f::1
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
X-List-Received-Date: Wed, 06 Nov 2019 14:58:01 -0000

On 11/06, Daniel Kiper wrote:
> On Tue, Nov 05, 2019 at 02:12:13PM +0100, Patrick Steinhardt wrote:
> > On Tue, Nov 05, 2019 at 12:54:38PM +0000, Max Tottenham via Grub-devel wrote:
> > > On 11/05, Patrick Steinhardt wrote:
> > > > +grub_err_t
> > > > +grub_json_parse (grub_json_t **out, const char *string, grub_size_t string_len)
> > > > +{
> > > > +  grub_size_t ntokens = 128;
> > > > +  grub_json_t *json = NULL;
> > > > +  jsmn_parser parser;
> > > > +  grub_err_t err;
> > > > +  int jsmn_err;
> > > > +
> > > > +  json = grub_zalloc (sizeof (*json));
> > > > +  if (!json)
> > > > +    return GRUB_ERR_OUT_OF_MEMORY;
> > > > +  json->idx = 0;
> > > > +  json->string = grub_strndup (string, string_len);
> > >
> > > I'm assuming the idea here is to ensure that the lifetime of the
> > > returned grub_json_t doesn't depend on the lifetime of the input string?
> > >
> > > This concerns me a little bit, from a quick scan - given your usage of
> > > grub_json_parse in the luks2 module it appears that json_header (the
> > > underlying input string) will always outlive the json object.
> > >
> > > In which case, as there are no other existing users, we may want to make
> > > the API contract "The lifetime/validity of the returned object is bound
> > > by that of the input string", if we can comment/document that clearly
> > > then there is no need for this extra allocation and we can simply do:
> > >
> > >     json->string = string;
> > >
> > >
> > > Thoughts?
> >
> > Thing is that the parser needs to modify the string. This is kind
> > of an optimization in order to avoid the need for calling
> > `strdup` when returning a string, e.g. in `grub_json_getstring`.
> > We just modify the underlying string to have a '\0' in the right
> > place and then return it directly. It might feel weird to callers
> > that the parsed string is getting modified under their hands,
> > which is why I decided to just `strdup` it.

Hmm I see, I suppose one final alternative would be to create a more
difficult to use API that requires the caller to provide the memory for
the resulting string (which would involve providing an interface to
supply information about the length of memory required).

Something like:

    char buff[DEFAULT_LEN] = { 0 };
    char *type;
    grub_err_t err = grub_json_getstring(NULL, keyslot, "type", &size);
    type = size < DEFAULT_LEN ? buff : grub_zmalloc(size);
    grub_json_getstring(type, keyslot "type", &size);
    ...

Although now that I mention that it seems like it's just a pain to get
right/use, so I think we can probably just discount that one out of
hand.
    


> >
> > That being said, I don't have any hard feelings about this. I'm
> > fine with avoiding the `grub_strndup`, and if it's documented so
> > that callers know that it's getting modified then it should be
> > safe enough.
> >

My personal thought is the fewer copies/allocations we do in GRUB the
better, I think It's reasonable to have the API consume the input string
while parsing it as long as it's well documented, and to put the onus on
the caller to provide a copy of the input string should they want to
keep the original around for some reason.


> > > > +  if (!json->string)
> > > > +    {
> > > > +      err = GRUB_ERR_OUT_OF_MEMORY;
> > > > +      goto out;
> > > > +    }
> > > > +
> > > > +  jsmn_init(&parser);
> > > > +
> > > > +  while (1)
> > > > +    {
> > > > +      json->tokens = grub_realloc (json->tokens, sizeof (jsmntok_t) * ntokens);
> > >
> > > According to the docs, calling jsmn_parse with tokens = NULL will return
> > > the number of tokens required to properly parse the JSON, without trying
> > > to 'allocate' them in the token buffer (with the 'ntokens' parameter
> > > being ignored)
> >
> > jsmn's examples curiously have the same realloc-loop that I do.
> > I'll check again and definitely convert to what you propose if
> > supported.
> 

I think that's because they have only two examples, one that expects a
maximum of 128 tokens and doesn't bother performing any dynamic
allocation, and another that reads from stdin in chunks - so the
input string length isn't known in advance.

In our case, we know the total input string size ahead of time (as it's
embedded in the binary header).

> In general if allocation functions are not called thousands times and
> do not alloc tons of memory then I think that data duplication gives
> us more flexibility here.
> 

I'm not sure it does, I suppose there is the case where we'd want to do
a debug dump of the string? But to do that you could simply take a copy
before parsing.


> >
> > free(3P) explicitly mandates that it may be called with a `NULL`
> > pointer as argument, in which case it will just do nothing.
> > `grub_free` is in fact doing the same, so we should be good here.
> 
> Yeah, that is correct/acceptable free()/grub_free() usage.
> 

Great!


I had one more comment about this patch which I forgot to send
last time:

+struct grub_json
+{
+  void *tokens;
+  char *string;
+  grub_size_t idx;
+};
+typedef struct grub_json grub_json_t;


Why is tokens declared as void* rather than jsmntok_t* ? There are a bunch of
casts back to jsmntok_t * as part of your wrapper.

Is the idea to attempt to provide a separation between grub_json_* and jsmn (to
allow other libraries to implement the JSON module?).  Or is there some sort of
pointer arithmetic I'm missing that requires the use of void*?

If it's the former, why don't we just do:

  typedef jsmntok_t grub_json_tok_t;
  struct grub_json
  {
    grub_json_tok_t *tokens;
    char *string;
    grub_size_t idx;
  };
  typedef struct grub_json grub_json_t;


For now and worry about other libraries later?


-- 
Max Tottenham       | mtottenh@akamai.com
Senior Software Engineer, Server Platform Engineering
/(* Akamai Technologies

